import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceProviderCardButton extends StatelessWidget {
  const ServiceProviderCardButton({
    super.key,
    required this.color,
    required this.text,
    required this.textColor,
  });
  final Color color;
  final String text;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 27,
      width: 95,
      child: ElevatedButton(
        onPressed: () => BlocProvider.of<HomeCubit>(context).showDetails(),
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          ),
          padding: WidgetStatePropertyAll(EdgeInsets.zero),
          shadowColor: WidgetStatePropertyAll(ColorManager.lightPrimary),
          backgroundColor: WidgetStatePropertyAll(color),
        ),
        child: Text(text, style: FontManager.s10w700(color: textColor)),
      ),
    );
  }
}
