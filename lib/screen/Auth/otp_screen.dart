import 'package:osta_app/data/model/auth_model/auth_verify_otp_model.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sms_autofill/sms_autofill.dart';

class OTPScreen extends StatefulWidget {
  const OTPScreen({super.key, required this.phone, required this.screen});
  final String phone;
  final Widget screen;
  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  String? _code;
  final TextEditingController _otpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _listenForCode();
  }

  Future<void> _listenForCode() async {
    await SmsAutoFill().listenForCode();
  }

  @override
  void dispose() {
    SmsAutoFill().unregisterListener();
    _otpController.dispose();
    super.dispose();
  }

  void _verifyOTP(AuthVerifyOtpModel otpModel, Widget screen) async {
    BlocProvider.of<AuthCubit>(context).submitOtp(otpModel, screen, context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            width: MediaQuery.sizeOf(context).width,
            height: MediaQuery.sizeOf(context).height / 3,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  child: SvgPicture.asset(
                    ImageManager.shaper1,
                    fit: BoxFit.fill,
                    height: 350,
                    width: MediaQuery.sizeOf(context).width * 0.8,
                  ),
                ),
                Positioned(
                  top: 150,
                  left: 0,
                  right: 0,
                  child: SvgPicture.asset(
                    ImageManager.logo2,
                    height: 50,
                    width: 90,
                  ),
                ),
                Positioned(
                  top: 250,
                  left: 0,
                  right: 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(TextManager.sendCode, style: FontManager.s16w700()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Container(
                  height: 50,
                  width: MediaQuery.sizeOf(context).width - 40,
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 100),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: ColorManager.darkGrey),
                  ),
                  child: Center(
                    child: PinFieldAutoFill(
                      onCodeChanged: (val) {
                        if (val != null && val.length == 4) {
                          _verifyOTP(
                            AuthVerifyOtpModel(phone: widget.phone, code: val),
                            widget.screen,
                          );
                        }
                      },
                      codeLength: 4,
                      decoration: UnderlineDecoration(
                        colorBuilder: FixedColorBuilder(ColorManager.darkGrey),
                      ),
                      currentCode: _code,
                      keyboardType: TextInputType.number,
                      controller: _otpController,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(TextManager.noCode, style: FontManager.s12w500()),
                    SizedBox(
                      height: 20,
                      child: TextButton(
                        onPressed:
                            () =>
                                BlocProvider.of<AuthCubit>(
                                  context,
                                ).resentCode(),
                        child: Text(
                          TextManager.resend,
                          style: FontManager.s12w700(
                            color: ColorManager.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
