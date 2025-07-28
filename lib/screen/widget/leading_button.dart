import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../home_screen/cubit/home_cubit.dart';

class LeadingButton extends StatelessWidget {
  const LeadingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      //onPressed: () => Get.back(),
      //onPressed: () => Navigator.of(context).pop(),
      onPressed: () {
        if (Get.previousRoute.isNotEmpty) {
          BlocProvider.of<HomeCubit>(context).changePage(0);
          Get.back();
        } else {
          print("مافيش صفحة أرجع لها");
        }
      },
      icon: Container(
        width: 37,
        height: 37,
        decoration: BoxDecoration(
          color: ColorManager.primary,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: Icon(Icons.arrow_back, color: ColorManager.white, size: 19),
        ),
      ),
    );
  }
}
