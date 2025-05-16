import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';

class TextRowSize14 extends StatelessWidget {
  const TextRowSize14({super.key, required this.text, this.withOutPadding});
  final String text;
  final bool? withOutPadding;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding:
              (withOutPadding ?? false)
                  ? const EdgeInsets.only(left: 0, right: 0, top: 0)
                  : const EdgeInsets.only(left: 40, right: 40, top: 20),
          child: Text(text, style: FontManager.s14w700()),
        ),
      ],
    );
  }
}
