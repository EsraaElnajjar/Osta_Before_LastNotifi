import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/screen/splash_screen/cubit/splash_cubit.dart';
import 'package:osta_app/screen/splash_screen/widget/logo_animate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<SplashCubit>(context).startSplash(context);
    return Scaffold(
      backgroundColor: ColorManager.primary,
      body: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: SvgPicture.asset(
              height: MediaQuery.sizeOf(context).height * 0.45,
              width: MediaQuery.sizeOf(context).width * 0.7,
              fit: BoxFit.fill,
              errorBuilder:
                  (context, error, stackTrace) =>
                      Center(child: Icon(Icons.error)),
              ImageManager.shaper1,
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Image.asset(
              height: MediaQuery.sizeOf(context).height * 0.33,
              width: MediaQuery.sizeOf(context).width,
              fit: BoxFit.cover,
              errorBuilder:
                  (context, error, stackTrace) =>
                      Center(child: Icon(Icons.error)),
              ImageManager.tools,
            ),
          ),
          LogoAnimate(),
        ],
      ),
    );
  }
}
