import 'package:osta_app/data/setting/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void progressDialog() {
  Get.dialog(ProgressWidget());
}

class ProgressWidget extends StatelessWidget {
  const ProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(color: ColorManager.primary),
    );
  }
}
