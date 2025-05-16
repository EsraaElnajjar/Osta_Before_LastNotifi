import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';

class ChoiceButtom extends StatelessWidget {
  const ChoiceButtom({super.key, required this.press, required this.text});
  final String text;
  final void Function()? press;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: press,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        height: MediaQuery.sizeOf(context).width * 0.4,
        width: MediaQuery.sizeOf(context).width * 0.4,
        decoration: BoxDecoration(
          color: ColorManager.lightPrimary,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: ColorManager.primary),
        ),
        child: Center(child: Text(text, style: FontManager.s16w600)),
      ),
    );
  }
}
