import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';

class CategoryBotton extends StatelessWidget {
  const CategoryBotton({
    super.key,
    required this.press,
    required this.image,
    required this.text,
    this.id,
    this.isMoreBtton,
  });
  final void Function()? press;
  final String text;
  final String image;
  final int? id;
  final bool? isMoreBtton;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: press,
      child: Column(
        children: [
          Container(
            height: 64,
            width: 64,
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              border:
                  ((isMoreBtton ?? false) &&
                          id ==
                              BlocProvider.of<HomeCubit>(context).subCatChoise)
                      ? Border.all(color: ColorManager.primary, width: 2)
                      : null,
              borderRadius: BorderRadius.circular(10),
              color: ColorManager.lightGrey,
            ),
            //صورة من api
            child: Center(
              child: SvgPicture.network(
                image,
                width: 33,
                height: 33,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
              ),
            ),
          ),
          SizedBox(
            width: 64,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 64,
                  child: Text(
                    text,
                    textAlign: TextAlign.center,
                    style: FontManager.s11w400(color: ColorManager.textHint),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
