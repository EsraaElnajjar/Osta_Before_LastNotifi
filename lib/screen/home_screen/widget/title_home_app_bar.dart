import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TitleHomeAppBar extends StatelessWidget {
  const TitleHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap:
              () => BlocProvider.of<HomeCubit>(context).locationButton(context),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 3, vertical: 4),
            height: 25,
            width: size < 400 ? 150 : 190,
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.location_on, color: ColorManager.grey, size: 21),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    return SizedBox(
                      width: size < 400 ? 90 : 130,
                      child: Text(
                        BlocProvider.of<HomeCubit>(context).loctionText(),
                        style: FontManager.s11w500(
                          color: ColorManager.textHint2,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  },
                ),
                SizedBox(width: 5),
                Container(
                  padding: EdgeInsets.all(0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: ColorManager.lightBlue,
                  ),
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    color: ColorManager.darkBlue,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
