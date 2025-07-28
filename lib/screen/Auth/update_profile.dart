import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/auth/user_updata.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/map/map_permission.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:flutter/material.dart';

class UpdateProfile extends StatelessWidget {
  const UpdateProfile({super.key, this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    TextEditingController username = TextEditingController(
      text: technician?.name,
    );
    TextEditingController mobil = TextEditingController(
      text: technician?.mobile,
    );
    TextEditingController email = TextEditingController(
      text: technician?.email,
    );
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        leading: LeadingButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(TextManager.account, style: FontManager.s14w700()),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 150,
              width: 150,
              child: Stack(
                children: [
                  // BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
                  //   builder: (context, state) {
                  //     return CircleAvatar(
                  //       foregroundImage: FileImage(
                  //         File(
                  //           BlocProvider.of<ServiceProviderCubit>(
                  //                 context,
                  //               ).profileImage?.path ??
                  //               "",
                  //         ),
                  //       ),
                  //       backgroundImage: NetworkImage(
                  //         Api.imagePath + (technician?.profileImage ?? ""),
                  //       ),
                  //       radius: 75,
                  //     );
                  //   },
                  // ),
                  BlocBuilder<ServiceProviderCubit, ServiceProviderState>(
                    builder: (context, state) {
                      final cubit = BlocProvider.of<ServiceProviderCubit>(context);
                      final profileImage = cubit.profileImage;

                      return CircleAvatar(
                        radius: 75,
                        backgroundImage: profileImage != null
                            ? FileImage(File(profileImage.path))
                            : NetworkImage(Api.imagePath + (technician?.profileImage ?? "")) as ImageProvider,
                      );
                    },
                  ),

                  Positioned(
                    right: 5,
                    bottom: 2,
                    child: Container(
                      height: 30,
                      width: 30,
                      color: ColorManager.white,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        onPressed:
                            () =>
                                BlocProvider.of<ServiceProviderCubit>(
                                  context,
                                ).uplodeProfileImage(),
                        icon: Icon(
                          Icons.edit,
                          color: ColorManager.primary,
                          size: 25,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                children: [
                  TextFormField(
                    controller: username,
                    decoration: InputDecoration(
                      hintText: TextManager.username,
                      hintStyle: FontManager.s12w400(
                        color: ColorManager.textHint2,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: mobil,
                    enabled: false,
                    decoration: InputDecoration(
                      hintText: TextManager.mobileHint,
                      hintStyle: FontManager.s12w400(
                        color: ColorManager.textHint2,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: email,
                    decoration: InputDecoration(
                      hintText: TextManager.email,
                      hintStyle: FontManager.s12w400(
                        color: ColorManager.textHint2,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  LoctionRow(),
                  SizedBox(height: 10),
                  TextFormField(
                    enabled: false,
                    decoration: InputDecoration(
                      hintText: TextManager.needLocation,
                      hintStyle: FontManager.s12w400(
                        color: ColorManager.textHint2,
                      ),
                      border: UnderlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width - 40,
                    height: 36,
                    child: ElevatedButton(
                      onPressed: () {
                        if (BlocProvider.of<ServiceProviderCubit>(
                              context,
                            ).profileImage !=
                            null) {
                          BlocProvider.of<AuthCubit>(context).updateProfile(
                            UserUpdata(
                              email: email.text,
                              name: username.text,
                              phone: mobil.text,
                              profileImage:
                                  BlocProvider.of<ServiceProviderCubit>(
                                    context,
                                  ).profileImage!,
                            ),
                          );
                        }
                      },
                      child: Text(
                        TextManager.save,
                        style: FontManager.s12w700(color: ColorManager.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
