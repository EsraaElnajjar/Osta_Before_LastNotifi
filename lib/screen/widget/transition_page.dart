import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<dynamic>? getOffAll(Widget screen) {
  return Get.offAll(
    screen,
    // duration: Duration(seconds: 1),
    // curve: Curves.ease,
    // transition: Transition.rightToLeftWithFade,
  );
}

Future<dynamic>? getOff(Widget screen) {
  return Get.off(
    screen,
    // duration: Duration(seconds: 1),
    // curve: Curves.ease,
    // transition: Transition.rightToLeftWithFade,
  );
}

Future<dynamic>? getTo(Widget screen) {
  return Get.to(
    screen,
    // duration: Duration(seconds: 1),
    // curve: Curves.ease,
    // transition: Transition.rightToLeftWithFade,
  );
}
