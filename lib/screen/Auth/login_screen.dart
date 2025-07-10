import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/widget/term_to_used.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:osta_app/screen/choice_screen/choice_screen.dart';
import 'package:permission_handler/permission_handler.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, required this.screen});
  final Widget screen;
  @override
  Widget build(BuildContext context) {
    TextEditingController phone = TextEditingController();
    return Scaffold(
      body: SingleChildScrollView(
        child: FutureBuilder(
          future: Permission.sms.request(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: LinearProgressIndicator());
            }
            return Column(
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
                      // Positioned(
                      //   top: 70,
                      //   right: 20,
                      //   child: GestureDetector(
                      //     onTap: () {
                      //       Navigator.push(
                      //         context,
                      //         MaterialPageRoute(builder: (context) => ChoiceScreen()),
                      //       );
                      //     },
                      //     child: Text(
                      //       TextManager.loginSmall,
                      //       style: FontManager.s12w700(),
                      //     ),
                      //   ),
                      // ),
                      Positioned(
                        top: 70,
                        right: 20,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => ChoiceScreen()),
                            );
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.arrow_back_ios,
                                size: 14,
                                color: Colors.black,
                              ),
                              //SizedBox(width: 1),
                              Text(
                                TextManager.loginSmall,
                                style: FontManager.s12w700(),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        top: 50,
                        left: 0,
                        right: 0,
                        child: SvgPicture.asset(
                          ImageManager.im2,
                          height: 176,
                          width: 176,
                        ),
                      ),
                      Positioned(
                        top: 225,
                        left: 0,
                        right: 0,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              TextManager.login,
                              style: FontManager.s16w700(
                                color: ColorManager.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(TextManager.noAccount, style: FontManager.s12w500()),
                    SizedBox(
                      height: 20,
                      child: TextButton(
                        onPressed:
                            () => BlocProvider.of<AuthCubit>(
                              context,
                            ).register(screen),
                        child: Text(
                          TextManager.createAccount,
                          style: FontManager.s12w700(
                            color: ColorManager.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                  child: Column(
                    children: [
                      TextFormField(
                        //validator: (value) {},
                        controller: phone,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.person, size: 24),
                          hintText: TextManager.mobileHint,
                        ),
                      ),
                      SizedBox(height: 25),
                      ElevatedButton(
                        onPressed:
                            () => BlocProvider.of<AuthCubit>(
                              context,
                            ).loginButton(phone: phone.text, screen: screen),
                        style: ButtonStyle(
                          fixedSize: WidgetStatePropertyAll(
                            Size(MediaQuery.sizeOf(context).width - 40, 42),
                          ),
                        ),
                        child: Text(
                          TextManager.login,
                          style: FontManager.s16w700(color: ColorManager.white),
                        ),
                      ),
                      TermToUsed(),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
