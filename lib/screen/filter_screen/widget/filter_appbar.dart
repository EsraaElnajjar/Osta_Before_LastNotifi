import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:flutter/material.dart';

AppBar filterAppbar(BuildContext context, String category, String subGategory) {
  return AppBar(
    backgroundColor: ColorManager.white,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(category, style: FontManager.s14w700()),
        Text(
          " - - > ",
          style: FontManager.s14w700(color: ColorManager.primary),
        ),
        Text(
          subGategory,
          style: FontManager.s14w700(color: ColorManager.primary),
        ),
      ],
    ),
    leading: LeadingButton(),
    bottom: PreferredSize(
      preferredSize: Size(MediaQuery.sizeOf(context).width, 50),
      child: Column(
        children: [
          Divider(),
          // Padding(
          //   padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.start,
          //     children: [
          //       Icon(Icons.filter_list, size: 20, color: ColorManager.primary),
          //       Text(TextManager.filter, style: FontManager.s12w700()),
          //     ],
          //   ),
          // ),
        ],
      ),
    ),
  );
}
