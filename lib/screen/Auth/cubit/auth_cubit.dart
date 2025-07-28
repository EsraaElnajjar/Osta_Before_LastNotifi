import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/model/auth_model/auth_login_model.dart';
import 'package:osta_app/data/model/auth_model/auth_register_model.dart';
import 'package:osta_app/data/model/auth_model/auth_verify_otp_model.dart';
import 'package:osta_app/data/models/auth/auth_controller.dart';
import 'package:osta_app/data/models/auth/user_updata.dart';
import 'package:osta_app/data/models/technicians/server_provider_controller.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/Auth/otp_screen.dart';
import 'package:osta_app/screen/Auth/register_screen.dart';
import 'package:osta_app/screen/home_screen/home_client_screen.dart';
import 'package:osta_app/screen/home_screen/home_server_provider.dart';
import 'package:osta_app/screen/service_provider_screen/service_provider_setting.dart';
import 'package:osta_app/screen/start/start.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sms_autofill/sms_autofill.dart';

import '../../home_screen/cubit/home_cubit.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  bool? auth;
  void register(Widget screen) => getTo(RegisterScreen(screen: screen));
  void login(Widget screen) => getOff(LoginScreen(screen: screen));
  void loginButton({required String phone, required Widget screen}) async {
    String signature = await signatureSms();
    String fireBaseToken = '789456tygh';
    AuthLoginModel loginModel = AuthLoginModel(
      phone: phone,
      firebaseKey: fireBaseToken,
      otpKey: signature,
    );
    bool state = await loginModel.login();
    if (state) {
      getOff(OTPScreen(phone: phone, screen: screen));
    }
  }

  Future<void> logout() async {
    var responce = await Api.dioWithToken.post(Api.logout).catchError((error) {
      getOffAll(Start());
      var storage = GetStorage();
      storage.remove('token');
      storage.remove('type');
      storage.remove('phone');
      return dio.Response(
        requestOptions: dio.RequestOptions(),
        statusCode: 500,
        statusMessage: error,
      );
    });
    if (responce.statusCode == 200) {
      var storage = GetStorage();
      storage.remove('token');
      storage.remove('type');
      storage.remove('phone');
    }
    auth = false;
    getOffAll(Start());
  }

  void registerButton({
    required BuildContext context,
    required String name,
    required Widget screen,
    required String phone,
  }) async {
    var storage = GetStorage();
    dialogAuth(
      context: context,
      type: storage.read('type') ?? 'client',
      name: name,
      phone: phone,
      screen: screen,
    );
  }

  void submitOtp(
    AuthVerifyOtpModel otpModel,
    Widget screen,
    BuildContext context,
  ) async {
    progressDialog();
    var response = await Api.dioWithOutToken.post(
      Api.verifyOtp,
      data: otpModel.verifyOtpData(),
    );
    if (response.statusCode == 200) {
      auth = true;
      var storage = GetStorage();
      String token = response.data['token'];
      storage.write('token', token.substring(2));
      storage.write('phone', otpModel.phone);
      if (token.startsWith('u')) {
        storage.write('type', 'client');
        getOffAll(HomeClientScreen());
        getTo(screen);
      } else {
        storage.write('type', 'technical');
        if (await ServerProviderController().checkProfile(context)) {
          getOffAll(HomeServerProvider());
          getTo(screen);
        }
        else {
          getOffAll(HomeServerProvider());
          getTo(ServiceProviderSetting());
        }
      }
    } else {
      Get.back();
      Get.snackbar('خطأ', 'تأكد من الاتصال بالانترنت والرمز المرسل');
    }
  }

  Future<bool> checkToken() async {
    if (auth ?? false) {
      emit(CheckAuth());
      return true;
    }
    var storeg = GetStorage();
    if (storeg.read('token') == null) return false;
    var respone = await Api.dioWithToken.get(Api.testToken).onError((
      error,
      stackTrace,
    ) {
      return dio.Response(
        requestOptions: dio.RequestOptions(),
        statusCode: 401,
      );
    });
    if (respone.statusCode == 200) {
      auth = true;
      emit(CheckAuth());
      return true;
    }
    return false;
  }

  void resentCode() {
    //String signature = await signatureSms();
  }
  void termToUsed() {}
  Future<String> signatureSms() async {
    return await SmsAutoFill().getAppSignature;
  }

  Future<dynamic> dialogAuth({
    required BuildContext context,
    required String phone,
    required Widget screen,
    required String name,
    required String type,
  }) {
    return Get.dialog(
      AlertDialog(
        titlePadding: EdgeInsets.zero,
        title: SizedBox(
          height: 80,
          child: Stack(
            children: [
              Positioned(
                top: 25,
                left: 0,
                right: 0,
                child: CircleAvatar(
                  maxRadius: 20,
                  minRadius: 20,
                  backgroundColor: ColorManager.primary,
                  child: Center(
                    child: Icon(Icons.warning_amber, color: ColorManager.white),
                  ),
                ),
              ),
              Positioned(
                top: 5,
                right: 5,
                child: IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(Icons.close, size: 25),
                ),
              ),
            ],
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(TextManager.attention, style: FontManager.s16w700()),
            SizedBox(height: 20),
            Text(TextManager.mustNote, style: FontManager.s12w400()),
            SizedBox(height: 10),
            SizedBox(
              height: 30,
              width: MediaQuery.sizeOf(context).width - 80,
              child: ElevatedButton(
                onPressed: () async {
                  String signature = await signatureSms();
                  String fireBaseToken = 'fdgjfgc567';
                  AuthRegisterModel registerModel = AuthRegisterModel(
                    phone: phone,
                    firebaseKey: fireBaseToken,
                    otpKey: signature,
                    name: name,
                    type: type,
                  );
                  bool state = await registerModel.register();
                  if (state) {
                    getOffAll(OTPScreen(phone: phone, screen: screen));
                  }
                },
                child: Text(
                  TextManager.ok,
                  style: FontManager.s12w700(color: ColorManager.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<TechnicianProfile?> getUserDaitels() async {
    var rest = await Api.dioWithToken.get(Api.getUserProFile);
    if (rest.statusCode == 200) {
      var tec = TechnicianProfile.fromJson(rest.data['data']);
      return tec;
    }
    return null;
  }

  Future<void> updateProfile(UserUpdata userdata) async {
    var b = await AuthController().updateUserProfile(userdata);
    if (b) {
      HomeCubit.get(Get.context!).changePage(0);
      getOffAll(HomeClientScreen());
    }
  }
}
