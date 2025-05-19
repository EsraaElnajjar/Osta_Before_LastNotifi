import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/widget/term_to_used.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key, required this.screen});
  final Widget screen;
  @override
  Widget build(BuildContext context) {
    TextEditingController phone = TextEditingController();
    TextEditingController name = TextEditingController();
    return Scaffold(
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 25, horizontal: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      TextManager.createAccount,
                      style: FontManager.s12w700(),
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height / 7),
                SvgPicture.asset(ImageManager.im1, height: 143, width: 143),
                SizedBox(height: 20),
                Text(
                  TextManager.createAccountToCompleteRequest,
                  style: FontManager.s16w700(color: ColorManager.primary),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(TextManager.haveAccount, style: FontManager.s12w500()),
                    SizedBox(
                      height: 20,
                      child: TextButton(
                        onPressed:
                            () => BlocProvider.of<AuthCubit>(
                              context,
                            ).login(screen),
                        child: Text(
                          TextManager.login,
                          style: FontManager.s12w700(
                            color: ColorManager.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                TextFormField(
                  //validator: (value) {},
                  controller: name,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person, size: 24),
                    hintText: TextManager.username,
                  ),
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: phone,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.phone_android, size: 24),
                    hintText: TextManager.mobileHint,
                  ),
                ),
                SizedBox(height: 25),
                ElevatedButton(
                  onPressed:
                      () => BlocProvider.of<AuthCubit>(context).registerButton(
                        context: context,
                        name: name.text,
                        screen: screen,
                        phone: phone.text,
                      ),
                  style: ButtonStyle(
                    fixedSize: WidgetStatePropertyAll(
                      Size(MediaQuery.sizeOf(context).width - 40, 42),
                    ),
                  ),
                  child: Text(
                    TextManager.createAccount,
                    style: FontManager.s16w700(color: ColorManager.white),
                  ),
                ),
                TermToUsed(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
