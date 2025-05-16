import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ServiceProviderInfoImage extends StatelessWidget {
  const ServiceProviderInfoImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      height: MediaQuery.sizeOf(context).width / 1.5,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageManager.person2)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          top: 30,
          bottom: 10,
          left: 10,
          right: 10,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LeadingButton(),
                IconButton(
                  onPressed:
                      () =>
                          BlocProvider.of<HomeCubit>(context).addTofavorite(0),
                  icon: Container(
                    width: 37,
                    height: 37,
                    decoration: BoxDecoration(
                      color: ColorManager.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.bookmark_outline_outlined,
                        color: ColorManager.primary,
                        size: 19,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 61,
                  height: 17,
                  color: ColorManager.lightPrimary2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        TextManager.quickResponse,
                        style: FontManager.s8w700,
                      ),
                      SvgPicture.asset(ImageManager.fire),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              '( ( 1.8K ${TextManager.review} ) 5.0  )',
                              style: FontManager.s12w400Wc(ColorManager.grey),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 12,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: 5,
                            scrollDirection: Axis.horizontal,
                            itemBuilder:
                                (context, index) => Icon(
                                  Icons.star,
                                  size: 20,
                                  color: ColorManager.gold,
                                ),
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_circle_left_rounded,
                        color: ColorManager.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
