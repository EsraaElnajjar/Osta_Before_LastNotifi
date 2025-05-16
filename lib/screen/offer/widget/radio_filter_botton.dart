import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RadioFilterBotton extends StatelessWidget {
  const RadioFilterBotton({super.key, required this.text, required this.value});
  final String text;
  final int value;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: FontManager.s11w700()),
        SizedBox(width: 10),
        Radio(
          activeColor: ColorManager.primary,
          value: value,
          groupValue: BlocProvider.of<OfferCubit>(context).filterOption,
          onChanged:
              (value) =>
                  BlocProvider.of<OfferCubit>(context).changeFilter(value),
        ),
      ],
    );
  }
}
