import 'package:osta_app/screen/home_screen/widget/bottom_bar_home.dart';
import 'package:osta_app/screen/home_screen/widget/floating_action_button_home.dart';
import 'package:flutter/material.dart';

class ScreenApp extends StatelessWidget {
  const ScreenApp({
    super.key,
    this.appbar,
    this.withoutFloatingButton,
    required this.body,
    this.isServiceProvider,
  });
  final PreferredSizeWidget? appbar;
  final Widget body;
  final bool? withoutFloatingButton;
  final bool? isServiceProvider;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton:
          withoutFloatingButton ?? false ? null : FloatingActionButtonHome(),
      appBar: appbar,
      body: body,
      bottomNavigationBar: BottomBarHome(isServiceProvider: isServiceProvider),
    );
  }
}
