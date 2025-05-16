import 'package:osta_app/data/setting/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

List<Widget> get actionsButtom {
  return [
    Padding(
      padding: const EdgeInsets.all(8.0),
      child: SvgPicture.asset(ImageManager.logoWhite, width: 52, height: 29),
    ),
  ];
}
