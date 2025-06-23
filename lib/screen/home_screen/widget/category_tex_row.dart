import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/data/model/help_category_model/help_category_model.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/category_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CategoryTexRow extends StatelessWidget {
  const CategoryTexRow({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: MediaQuery.sizeOf(context).width,
          height: 40,
          child: FutureBuilder<List<HelpCategoryModel>>(
            initialData: [],
            future: BlocProvider.of<HomeCubit>(
              context,
            ).getCategoryText(context),
            builder: (context, snapshot) {
              return Skeletonizer(
                enabled: snapshot.connectionState == ConnectionState.waiting,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount:
                      BlocProvider.of<HomeCubit>(context).textCategory.length,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return Row(
                        children: [
                          SizedBox(width: 15),
                          CategoryText(text: TextManager.all, index: -1),
                          CategoryText(
                            text:
                                snapshot.data == null
                                    ? ""
                                    : snapshot.data?[index].name ?? "",
                            index: snapshot.data?[index].id ?? -1,
                          ),
                        ],
                      );
                    }
                    if (index == snapshot.data?.length) {
                      return Row(
                        children: [
                          CategoryText(
                            text: snapshot.data?[index].name ?? "",
                            index: snapshot.data?[index].id ?? -1,
                          ),
                          SizedBox(width: 15),
                        ],
                      );
                    }
                    return CategoryText(
                      text: snapshot.data?[index].name ?? "",
                      index: snapshot.data?[index].id ?? -1,
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
