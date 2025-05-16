import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';

class TodoWidget extends StatelessWidget {
  const TodoWidget({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 19,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: ColorManager.lightPrimary2,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        text,
        style: FontManager.s10w400(color: ColorManager.primary),
      ),
    );
  }
}
