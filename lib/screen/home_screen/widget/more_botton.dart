import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MoreBotton extends StatelessWidget {
  const MoreBotton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28,
      width: 75,
      child: ElevatedButton(
        style: ButtonStyle(
          padding: WidgetStatePropertyAll(EdgeInsets.zero),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: ColorManager.primary),
            ),
          ),
          backgroundColor: WidgetStatePropertyAll(ColorManager.primary),
        ),
        onPressed:
            () => BlocProvider.of<HomeCubit>(
              context,
            ).categoriesMoreButton(context),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              TextManager.more,
              style: FontManager.s12w400Wc(ColorManager.white),
            ),
            Icon(Icons.keyboard_arrow_left, color: ColorManager.white),
          ],
        ),
      ),
    );
  }
}
