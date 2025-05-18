import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

PreferredSize underHomeAppbar(BuildContext context, {String? hintSearchBox}) {
  TextEditingController controller = TextEditingController();
  return PreferredSize(
    preferredSize: Size(MediaQuery.sizeOf(context).width, 40),
    child: Stack(
      children: [
        Container(
          decoration: BoxDecoration(color: ColorManager.white),
          width: MediaQuery.sizeOf(context).width,
          height: 40,
        ),
        Container(
          decoration: BoxDecoration(color: ColorManager.primary),
          width: MediaQuery.sizeOf(context).width,
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          child: Container(
            height: 36,
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextField(
              keyboardType: TextInputType.text,
              onSubmitted:
                  (val) =>
                      BlocProvider.of<HomeCubit>(context).searchTextInput(val),
              controller: controller,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: ColorManager.grey),
                hintStyle: FontManager.s14w400(color: ColorManager.textHint2),
                hintText: hintSearchBox ?? TextManager.whatsSearch,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: ColorManager.darkGrey),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: ColorManager.grey),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
