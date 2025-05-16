import 'package:osta_app/screen/home_screen/widget/appbar_home.dart';
import 'package:osta_app/screen/home_screen/widget/home_body.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';

class HomeClientScreen extends StatelessWidget {
  const HomeClientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenApp(appbar: appBarHome(context), body: HomeBody());
  }
}
