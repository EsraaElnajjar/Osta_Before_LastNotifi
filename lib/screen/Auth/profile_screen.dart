import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/technicians/technicians_controller.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/abut_us.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/Auth/update_profile.dart';
import 'package:osta_app/screen/service_provider_screen/service_provider_setting.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var storeg = GetStorage();
    var type = storeg.read('type');
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        child: FutureBuilder(
          future:
              type == 'client'
                  ? BlocProvider.of<AuthCubit>(context).getUserDaitels()
                  : TechniciansController().getProfileByToken(context),
          initialData: null,
          builder: (context, snapshot) {
            return Skeletonizer(
              enabled: snapshot.connectionState == ConnectionState.waiting,
              child: Stack(
                children: [
                  Image.network(
                    Api.imagePath + (snapshot.data?.profileImage ?? ""),
                    height: 240,
                    width: MediaQuery.sizeOf(context).width,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (context, error, stackTrace) => Image.asset(
                          ImageManager.person2,
                          height: 240,
                          width: MediaQuery.sizeOf(context).width,
                          fit: BoxFit.cover,
                        ),
                  ),
                  Container(
                    height: 240,
                    width: MediaQuery.sizeOf(context).width,
                    color: ColorManager.lightPrimary1,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          ImageManager.logo2,
                          height: 40,
                          width: 74,
                        ),
                        SizedBox(height: 10),
                        Text(
                          snapshot.data?.name ?? "",
                          style: FontManager.s16w700(color: ColorManager.white),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: MediaQuery.sizeOf(context).width,
                      height: MediaQuery.sizeOf(context).height - 200,
                      decoration: BoxDecoration(
                        color: ColorManager.lightGrey,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(40),
                          topRight: Radius.circular(40),
                        ),
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: SingleChildScrollView(
                            physics: BouncingScrollPhysics(),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(20),
                                      margin: EdgeInsets.only(
                                        top: 20,
                                        left: 20,
                                        right: 20,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorManager.white,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Column(
                                        children: [
                                          ProfileOption(
                                            press: () {
                                              var storage = GetStorage();
                                              var type = storage.read('type');
                                              type == "client"
                                                  ? getTo(
                                                    UpdateProfile(
                                                      technician: snapshot.data,
                                                    ),
                                                  )
                                                  : getTo(
                                                    ServiceProviderSetting(
                                                      technician: snapshot.data,
                                                    ),
                                                  );
                                            },
                                            icon: Icons.person_outlined,
                                            text: TextManager.personalAccount,
                                          ),
                                          ProfileOption(
                                            icon: Icons.stars_outlined,
                                            text: TextManager.evaluationApp,
                                          ),
                                          ProfileOption(
                                            icon: Icons.join_full,
                                            text: TextManager.joinService,
                                            isEnd: true,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: EdgeInsets.all(20),
                                      margin: EdgeInsets.only(
                                        left: 20,
                                        right: 20,
                                        top: 40,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorManager.white,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Column(
                                        children: [
                                          ProfileOption(
                                            icon: Icons.chat_bubble_outline,
                                            text: TextManager.contactUs,
                                          ),
                                          ProfileOption(
                                            press: () => getTo(AbutUs()),
                                            icon: Icons.question_mark_sharp,
                                            text: TextManager.aboutUs,
                                          ),
                                          ProfileOption(
                                            icon: Icons.privacy_tip_outlined,
                                            text: TextManager.privacyPolicy,
                                            isEnd: true,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Column(
                                  children: [
                                    SizedBox(
                                      width:
                                          MediaQuery.sizeOf(context).width - 80,
                                      height: 40,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          if (snapshot.data != null) {
                                            BlocProvider.of<AuthCubit>(
                                              context,
                                            ).logout();
                                          } else {
                                            getOff(
                                              LoginScreen(
                                                screen: ProfileScreen(),
                                              ),
                                            );
                                          }
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              snapshot.data != null
                                                  ? TextManager.logout
                                                  : TextManager.login,
                                              style: FontManager.s12w700(
                                                color: ColorManager.white,
                                              ),
                                            ),
                                            Container(
                                              height: 26,
                                              width: 26,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                                color: ColorManager.white,
                                              ),
                                              child: Center(
                                                child: Icon(
                                                  snapshot.data != null
                                                      ? Icons.arrow_forward_ios
                                                      : Icons.login,
                                                  size: 15,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 30),
                                    Text(TextManager.version),
                                    SizedBox(height: 40),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class ProfileOption extends StatelessWidget {
  const ProfileOption({
    super.key,
    required this.icon,
    required this.text,
    this.isEnd,
    this.press,
  });
  final String text;
  final IconData icon;
  final bool? isEnd;
  final Function()? press;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: press,
      child: SizedBox(
        height: isEnd ?? false ? 30 : 50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 20, color: ColorManager.primary),
                    SizedBox(width: 10),
                    Text(
                      text,
                      style: FontManager.s12w400(color: ColorManager.textHint2),
                    ),
                  ],
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                  color: ColorManager.textHint2,
                ),
              ],
            ),
            Visibility(
              visible: !(isEnd ?? false),
              child: Divider(color: ColorManager.dividerLine),
            ),
          ],
        ),
      ),
    );
  }
}
