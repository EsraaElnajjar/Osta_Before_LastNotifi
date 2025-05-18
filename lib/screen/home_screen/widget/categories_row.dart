import 'package:osta_app/data/model/categories_model/categories_model.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesRow extends StatelessWidget {
  const CategoriesRow({super.key, required this.category});
  final CategoriesModel category;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InkWell(
        onTap:
            () => BlocProvider.of<HomeCubit>(
              context,
            ).categoriesButton(category, context),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(TextManager.categories, style: FontManager.s18w700),
            Row(
              children: [
                Text(TextManager.more, style: FontManager.s18w700),
                Icon(Icons.keyboard_arrow_left, color: ColorManager.darkBlue),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
