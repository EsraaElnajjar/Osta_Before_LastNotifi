import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TermToUsed extends StatelessWidget {
  const TermToUsed({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(TextManager.whenInsertMobile, style: FontManager.s12w500()),
        TextButton(
          onPressed: () => BlocProvider.of<AuthCubit>(context).termToUsed(),
          child: Text(
            TextManager.termToUsed,
            style: FontManager.s12w700(color: ColorManager.primary),
          ),
        ),
      ],
    );
  }
}
