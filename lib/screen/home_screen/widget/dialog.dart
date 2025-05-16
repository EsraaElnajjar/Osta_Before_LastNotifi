import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<dynamic> dialog({required Widget title, required Widget content}) {
  return Get.dialog(
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
      child: AlertDialog(title: title, content: content),
    ),
  );
}
