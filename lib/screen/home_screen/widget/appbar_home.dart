import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/home_screen/widget/actions_buttom.dart';
import 'package:osta_app/screen/home_screen/widget/landing_appbar.dart';
import 'package:osta_app/screen/home_screen/widget/title_home_app_bar.dart';
import 'package:osta_app/screen/home_screen/widget/under_home_appbar.dart';
import 'package:flutter/material.dart';

AppBar appBarHome(BuildContext context, {String? hintSearchBox}) {
  return AppBar(
    backgroundColor: ColorManager.primary,
    leadingWidth: 98,
    leading: LandingAppbar(),
    actions: actionsButtom,
    title: TitleHomeAppBar(),
    bottom: underHomeAppbar(context, hintSearchBox: hintSearchBox),
  );
}
