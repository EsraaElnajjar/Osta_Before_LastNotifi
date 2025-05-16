import 'package:osta_app/data/setting/image_manager.dart';
import 'package:flutter/material.dart';

class ShaperHomeAppBar extends StatelessWidget {
  const ShaperHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Image.asset(
          width: MediaQuery.sizeOf(context).width * 0.8,
          ImageManager.shaper2,
          fit: BoxFit.fill,
        ),
      ],
    );
  }
}
