import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/categories/categories.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/category_botton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IconRow extends StatelessWidget {
  const IconRow({super.key, required this.isFirst, required this.list});
  final bool isFirst;
  final List<Category> list;
  //ارسال قائمة بالعناصر مع تحديد اذا كانت القائمة الأولى أو الثانية
  @override
  Widget build(BuildContext context) {
    List<Category> listcat = [];
    for (int i = 0; i < list.length; i++) {
      if (isFirst) {
        if (i % 2 == 0) {
          listcat.add(list[i]);
        }
      } else {
        if (i % 2 != 0) {
          listcat.add(list[i]);
        }
      }
    }
    if (!isFirst && list.length % 2 != 0) {
      listcat.add(list[0]);
    }
    return SizedBox(
      height: 100,
      child: ListView.builder(
        itemCount: listcat.length,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Row(
              children: [
                SizedBox(width: 10),
                CategoryBotton(
                  image: Api.imagePath + listcat[index].icon,
                  press:
                      () => BlocProvider.of<HomeCubit>(
                        context,
                      ).categoriesButton(listcat[index], context),
                  text: listcat[index].translations.firstOrNull?.name ?? "",
                ),
              ],
            );
          }
          if (index == list.length) {
            return Row(
              children: [
                CategoryBotton(
                  id: listcat[index].id,
                  image: Api.imagePath + listcat[index].icon,
                  press:
                      () => BlocProvider.of<HomeCubit>(
                        context,
                      ).categoriesButton(listcat[index], context),
                  text: listcat[index].translations.firstOrNull?.name ?? "",
                ),
                SizedBox(width: 10),
              ],
            );
          }
          return CategoryBotton(
            id: listcat[index].id,
            image: Api.imagePath + listcat[index].icon,
            press:
                () => BlocProvider.of<HomeCubit>(
                  context,
                ).categoriesButton(listcat[index], context),
            text: listcat[index].translations.firstOrNull?.name ?? "",
          );
        },
      ),
    );
  }
}
