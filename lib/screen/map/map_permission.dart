import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/map/map_screen.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class MapPermission extends StatelessWidget {
  const MapPermission({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        leading: LeadingButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.asset(ImageManager.map, width: 188, height: 181),
              Text(
                TextManager.needLocation,
                style: FontManager.s12w400(color: ColorManager.darkGrey2),
              ),
              Column(
                children: [
                  LoctionRow(),
                  Divider(color: ColorManager.darkGrey2),
                ],
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width,
                child: ElevatedButton(
                  onPressed: () async {
                    var location = await Geolocator.checkPermission();
                    if (location == LocationPermission.denied) {
                      var b = await Geolocator.requestPermission();
                      if (b == LocationPermission.denied) {
                        Get.back();
                        Get.snackbar(
                          'خطأ',
                          'لا يمكن اتمام العملية يدون الحصول على صلاحية تحديد الموقع',
                        );
                      } else {
                        getOff(MapScreen());
                      }
                    } else {
                      getOff(MapScreen());
                    }
                  },
                  child: Text(
                    TextManager.done,
                    style: FontManager.s12w700(color: ColorManager.white),
                  ),
                ),
              ),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}

class LoctionRow extends StatelessWidget {
  const LoctionRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          //TextManager.enterYourCurrentLocation,
          'موقعك الحالى',
          style: FontManager.s12w700(),
        ),
        Row(
          children: [
            Icon(Icons.map_sharp, color: ColorManager.primary),
            SizedBox(width: 5),
            Text(
              TextManager.onTheMap,
              style: FontManager.s8w400wC(color: ColorManager.darkGrey2),
            ),
          ],
        ),
      ],
    );
  }
}
