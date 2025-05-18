import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomBarBotten extends StatelessWidget {
  const BottomBarBotten({
    super.key,
    required this.icon,
    required this.text,
    required this.order,
    this.isServiceProvider,
  });
  final IconData icon;
  final String text;
  final int order;
  final bool? isServiceProvider;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed:
          () => BlocProvider.of<HomeCubit>(
            context,
          ).bottomBarButton(context, order, isServiceProvider ?? false),
      icon: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          bool check = order == BlocProvider.of<HomeCubit>(context).page;
          return Column(
            children: [
              Icon(
                icon,
                size: 24,
                color: check ? ColorManager.primary : ColorManager.darkGrey,
              ),
              //SvgPicture.asset(icon),
              Text(
                text,
                style: FontManager.s12w300(
                  check ? ColorManager.primary : ColorManager.darkGrey,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
