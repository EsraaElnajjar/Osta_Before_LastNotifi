import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';

class TextRowSize18 extends StatelessWidget {
  const TextRowSize18({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text(text, style: FontManager.s18w700),
        ),
      ],
    );
  }
}
