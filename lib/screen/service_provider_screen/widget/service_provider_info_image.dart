import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/favorites/cubit/favorite_cubit.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ServiceProviderInfoImage extends StatelessWidget {
  const ServiceProviderInfoImage({super.key, this.serviseProviderModel});
  final TechnicianProfile? serviseProviderModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      height: MediaQuery.sizeOf(context).width / 1.5,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            Api.imagePath + (serviseProviderModel?.profileImage ?? ""),
          ),
        ),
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
                Row(
                  children: [
                    // IconButton(
                    //   onPressed: () {},
                    //   icon: Container(
                    //     width: 37,
                    //     height: 37,
                    //     decoration: BoxDecoration(
                    //       color: ColorManager.white,
                    //       borderRadius: BorderRadius.circular(50),
                    //     ),
                    //     child: Center(
                    //       child: Icon(
                    //         Icons.share,
                    //         color: ColorManager.primary,
                    //         size: 19,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    IconButton(
                      onPressed:
                          () => BlocProvider.of<FavoriteCubit>(
                            context,
                          ).addToFavorite(serviseProviderModel?.id ?? -1),
                      icon: Container(
                        width: 37,
                        height: 37,
                        decoration: BoxDecoration(
                          color: ColorManager.white,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Center(
                          child: Icon(
                            BlocProvider.of<FavoriteCubit>(
                                  context,
                                ).listFavorit.any(
                                  (element) =>
                                      element.id == serviseProviderModel?.id,
                                )
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: ColorManager.primary,
                            size: 19,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Visibility(
                  visible: serviseProviderModel?.isFastResponder ?? false,
                  child: Container(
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
                ),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: ColorManager.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                '( ( ${serviseProviderModel?.ratingsCount ?? 0}K ${TextManager.review} ) ${serviseProviderModel?.rating ?? 0}  )',
                                style: FontManager.s8w400wC(
                                  color: ColorManager.black,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 12,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: 5,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                if ((serviseProviderModel?.rating ?? 0) <=
                                    index) {
                                  return Icon(
                                    Icons.star,
                                    size: 12,
                                    color: ColorManager.gold,
                                  );
                                } else {
                                  return Icon(
                                    Icons.star_border,
                                    size: 12,
                                    color: ColorManager.darkGrey2,
                                  );
                                }
                              },
                            ),
                          ),
                        ],
                      ),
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
