import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class LandingAppbar extends StatelessWidget {
  const LandingAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(),
              onPressed:
                  () => BlocProvider.of<HomeCubit>(context).alertButtom(),
              icon: SvgPicture.asset(
                ImageManager.alert,
                fit: BoxFit.fill,
                height: 24,
              ),
            ),
            Visibility(
              visible: BlocProvider.of<HomeCubit>(context).haveYouMessage(),
              child: Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 13,
                  height: 13,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: ColorManager.red,
                  ),
                ),
              ),
            ),
          ],
        ),
        IconButton(
          onPressed:
              () => BlocProvider.of<HomeCubit>(context).allMessageButtom(),
          padding: EdgeInsets.zero,
          constraints: BoxConstraints(),
          icon: SvgPicture.asset(
            ImageManager.chat,
            fit: BoxFit.fill,
            height: 24,
          ),
        ),
      ],
    );
  }
}
