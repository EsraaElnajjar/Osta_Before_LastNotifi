import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/choice_screen/cubit/choice_cubit.dart';
import 'package:osta_app/screen/choice_screen/widget/choice_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ChoiceScreen extends StatelessWidget {
  const ChoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 150),
              child: SvgPicture.asset(
                ImageManager.logo2,
                width: MediaQuery.sizeOf(context).width * 0.3,
                fit: BoxFit.fill,
              ),
            ),
            Column(
              children: [
                Text(TextManager.areYou, style: FontManager.s28w600()),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ChoiceButtom(
                      press:
                          () =>
                              BlocProvider.of<ChoiceCubit>(
                                context,
                              ).serviceprovider(),
                      text: TextManager.serviceprovider,
                    ),
                    ChoiceButtom(
                      press:
                          () => BlocProvider.of<ChoiceCubit>(context).client(),
                      text: TextManager.client,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
