import 'package:osta_app/screen/filter_screen/widget/body_filter_screen.dart';
import 'package:osta_app/screen/filter_screen/widget/filter_appbar.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenApp(appbar: filterAppbar(context), body: BodyFilterScreen());
  }
}
