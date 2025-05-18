import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/model/auth_model/auth_login_model.dart';
import 'package:osta_app/data/model/auth_model/auth_register_model.dart';
import 'package:osta_app/data/model/auth_model/auth_verify_otp_model.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/Auth/otp_screen.dart';
import 'package:osta_app/screen/Auth/register_screen.dart';
import 'package:osta_app/screen/start/start.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sms_autofill/sms_autofill.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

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
    var responce = await Api.dioWithToken.post(Api.logout);
    if (responce.statusCode == 200) {
      var storage = GetStorage();
      storage.remove('token');
      storage.remove('type');
      storage.remove('phone');
    }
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

  void submitOtp(AuthVerifyOtpModel otpModel, Widget screen) async {
    var response = await Api.dioWithOutToken.post(
      Api.verifyOtp,
      data: otpModel.verifyOtpData(),
    );
    if (response.statusCode == 200) {
      var storage = GetStorage();
      String token = response.data['token'];
      storage.write('token', token.substring(2));
      storage.write('phone', otpModel.phone);
      if (token.startsWith('u')) {
        storage.write('type', 'client');
      } else {
        storage.write('type', 'technical');
      }
      getOff(screen);
    }
  }

  Future<bool> checkToken() async {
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
      return true;
    }
    return false;
  }

  Future<void> sendReport() async {
    // ignore: unused_local_variable
    String? choise;
    TextEditingController notes = TextEditingController();
    List<DropdownMenuItem<String>> list = [];
    List<String> user = [
      'تأخير الفني عن الموعد',
      'عدم الحضور إطلاقًا',
      'سوء في أداء العمل',
      'زيادة غير مبررة في السعر',
      'سوء التعامل أو الكلام',
      'عدم إحضار المعدات اللازمة',
      'إلغاء فجائي للخدمة',
      'شيئ أخر',
    ];
    List<String> tecnical = [
      'عدم التزام العميل بالموعد',
      'العنوان غير دقيق أو صعب الوصول',
      'سلوك غير لائق من العميل',
      'الطلب غير مطابق للوصف',
      'إلغاء فجائي من العميل',
      'عدم دفع المبلغ المطلوب',
      'طلب أعمال إضافية خارج الطلب',
      'بيئة العمل غير آمنة أو غير مريحة',
      'شيئ أخر',
    ];
    var storage = GetStorage();
    var type = storage.read('type');

    for (var element in type == 'clinet' ? user : tecnical) {
      list.add(
        DropdownMenuItem(
          value: element,
          child: Text(
            element,
            style: FontManager.s10w700(color: ColorManager.black),
          ),
        ),
      );
    }

    Get.dialog(
      AlertDialog(
        title: Center(
          child: Text(
            'الرجاء توصيف المشكلة',
            style: FontManager.s12w700(color: ColorManager.black),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              hint: Text(
                'حدد نوع الشكوى',
                style: FontManager.s10w700(color: ColorManager.textHint2),
              ),
              borderRadius: BorderRadius.circular(10),
              items: list,
              onChanged: (value) => choise = value,
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: TextFormField(
                decoration: InputDecoration(hintText: 'توصيف المشكلة'),
                controller: notes,
                maxLines: 4,
                minLines: 4,
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 30,
              child: ElevatedButton(
                onPressed: () {},
                child: Text(
                  'ارسال',
                  style: FontManager.s12w700(color: ColorManager.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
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
}
