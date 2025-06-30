import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/add_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FloatingActionButtonHome extends StatelessWidget {
  const FloatingActionButtonHome({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed:
          () => BlocProvider.of<HomeCubit>(
            context,
          ).addRequst(AddServiceScreen(), context),
      shape: CircleBorder(eccentricity: 1),
      backgroundColor: ColorManager.primary,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            TextManager.plus,
            style: FontManager.s12w700(color: ColorManager.white),
          ),
          Text(
            TextManager.order,
            style: FontManager.s12w700(color: ColorManager.white),
          ),
        ],
      ),
    );
  }
}
