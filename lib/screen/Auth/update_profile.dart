import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/map/map_permission.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:flutter/material.dart';

class UpdateProfile extends StatelessWidget {
  const UpdateProfile({super.key});

  @override
  Widget build(BuildContext context) {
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
                  CircleAvatar(
                    backgroundImage: AssetImage(ImageManager.profileEmpty),
                    radius: 75,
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
                        onPressed: () {},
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
                    decoration: InputDecoration(
                      hintText: TextManager.username,
                      hintStyle: FontManager.s12w400(
                        color: ColorManager.textHint2,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: TextManager.mobileHint,
                      hintStyle: FontManager.s12w400(
                        color: ColorManager.textHint2,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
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
                      onPressed: () {},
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
