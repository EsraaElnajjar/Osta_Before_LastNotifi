import 'package:osta_app/data/model/categories_model/categories_model.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/category_botton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IconRow extends StatelessWidget {
  const IconRow({super.key, required this.isFirst, required this.list});
  final bool isFirst;
  final List<CategoriesModel> list;
  //ارسال قائمة بالعناصر مع تحديد اذا كانت القائمة الأولى أو الثانية
  @override
  Widget build(BuildContext context) {
    bool even = list.length % 2 == 0;
    int num = (list.length / 2).toInt();
    return SizedBox(
      height: 100,
      child: ListView.builder(
        itemCount: isFirst ? (even ? num : num + 1) : num,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Row(
              children: [
                SizedBox(width: 10),
                CategoryBotton(
                  image: list[index].icon,
                  press:
                      () => BlocProvider.of<HomeCubit>(
                        context,
                      ).categoriesButton(list[index]),
                  text: list[index].translations.firstOrNull?.name ?? "",
                ),
              ],
            );
          }
          if (index == list.length) {
            return Row(
              children: [
                CategoryBotton(
                  image: list[index].icon,
                  press:
                      () => BlocProvider.of<HomeCubit>(
                        context,
                      ).categoriesButton(list[index]),
                  text: list[index].translations.firstOrNull?.name ?? "",
                ),
                SizedBox(width: 10),
              ],
            );
          }
          return CategoryBotton(
            image: list[index].icon,
            press:
                () => BlocProvider.of<HomeCubit>(
                  context,
                ).categoriesButton(list[index]),
            text: list[index].translations.firstOrNull?.name ?? "",
          );
        },
      ),
    );
  }
}
