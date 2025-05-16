import 'package:osta_app/data/setting/color_manager.dart';
import 'package:flutter/material.dart';

class ContainerComment extends StatelessWidget {
  const ContainerComment({super.key, this.child});
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width - 20,
      margin: EdgeInsets.only(left: 20, right: 20, top: 5),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: ColorManager.lightGrey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}
