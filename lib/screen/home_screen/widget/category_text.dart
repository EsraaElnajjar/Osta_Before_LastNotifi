import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryText extends StatelessWidget {
  const CategoryText({super.key, required this.text, required this.index});
  final String text;
  final int index;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:
          () => BlocProvider.of<HomeCubit>(context).categoryTextButton(text),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return Container(
            height: 35,
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color:
                  BlocProvider.of<HomeCubit>(context).textCategoryChaice ==
                          index
                      ? ColorManager.primary
                      : ColorManager.lightGrey,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.transparent),
            ),
            child: Center(
              child: Text(
                text,
                style: FontManager.s10w400(
                  color:
                      BlocProvider.of<HomeCubit>(context).textCategoryChaice ==
                              index
                          ? ColorManager.white
                          : ColorManager.textHint,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:osta_app/data/setting/color_manager.dart';
// import 'package:osta_app/data/setting/font_manager.dart';
// import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
//
// class CategoryText extends StatelessWidget {
//   const CategoryText({super.key, required this.text, required this.index});
//   final String text;
//   final int index;
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         // 🟢 خزّن index عشان التفعيل البصري
//         BlocProvider.of<HomeCubit>(context).setSelectedCategoryIndex(index);
//         // 🔵 فلتر بالاسم مش بالـ id
//         BlocProvider.of<HomeCubit>(context).categoryTextButton(text);
//       },
//       child: BlocBuilder<HomeCubit, HomeState>(
//         builder: (context, state) {
//           final isSelected = BlocProvider.of<HomeCubit>(context).textCategoryChaice == index;
//           return Container(
//             height: 35,
//             margin: const EdgeInsets.all(5),
//             padding: const EdgeInsets.symmetric(horizontal: 8),
//             decoration: BoxDecoration(
//               color: isSelected ? ColorManager.primary : ColorManager.lightGrey,
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(color: Colors.transparent),
//             ),
//             child: Center(
//               child: Text(
//                 text,
//                 style: FontManager.s10w400(
//                   color: isSelected ? ColorManager.white : ColorManager.textHint,
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
