import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/models/categories/categories.dart';
import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/home_screen/widget/category_botton.dart';
import 'package:osta_app/screen/home_screen/widget/icon_row.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CategoryWidget extends StatelessWidget {
  const CategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: ColorManager.white,
      ),
      child: FutureBuilder(
        future: BlocProvider.of<CategoriesCubit>(context).getcategoryList(),
        initialData: List<Category>.empty(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Column(children: [LoadingWidget(), LoadingWidget()]);
          }
          if (snapshot.data == null) {
            return Column(
              children: [
                IconRow(isFirst: true, list: []),
                IconRow(isFirst: false, list: []),
              ],
            );
          }
          return Column(
            children: [
              IconRow(isFirst: true, list: snapshot.data!),
              IconRow(isFirst: false, list: snapshot.data!),
            ],
          );
        },
      ),
    );
  }
}

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: SizedBox(
        height: 100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 10,
          itemBuilder: (context, index) {
            return CategoryBotton(
              id: 0,
              image: "snapshot.data?[index].icon ?? ",
              press: () {},
              text: "uhfdjk;slfjgfldskfjg",
            );
          },
        ),
      ),
    );
  }
}
