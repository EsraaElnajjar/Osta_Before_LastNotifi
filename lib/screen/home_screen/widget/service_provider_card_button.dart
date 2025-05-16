import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';

class ServiceProviderCardButton extends StatelessWidget {
  const ServiceProviderCardButton({
    super.key,
    required this.color,
    required this.text,
    required this.textColor,
    required this.press,
  });
  final Color color;
  final String text;
  final Color textColor;
  final Function() press;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 27,
      width: 95,
      child: ElevatedButton(
        onPressed: () => press,
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          ),
          padding: WidgetStatePropertyAll(EdgeInsets.zero),
          shadowColor: WidgetStatePropertyAll(ColorManager.lightPrimary),
          backgroundColor: WidgetStatePropertyAll(color),
        ),
        child: Text(text, style: FontManager.s10w700(color: textColor)),
      ),
    );
  }
}
