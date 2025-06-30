import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/favorites/cubit/favorite_cubit.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';

class ServiceProviderCardInfo extends StatelessWidget {
  const ServiceProviderCardInfo({super.key, this.serverProviderModel});
  final TechnicianProfile? serverProviderModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.network(
          Api.imagePath + (serverProviderModel?.profileImage ?? ""),
          errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
          height: 50,
          width: 50,
          fit: BoxFit.fill,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: [
                Visibility(
                  visible: true,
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
                SizedBox(width: 5),
                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    return Visibility(
                      visible:
                          BlocProvider.of<AuthCubit>(context).auth ?? false,
                      child: BlocBuilder<FavoriteCubit, FavoriteState>(
                        builder: (context, state) {
                          return InkWell(
                            onTap:
                                () => BlocProvider.of<FavoriteCubit>(
                                  context,
                                ).addToFavorite(serverProviderModel?.id ?? 0),
                            child:
                                BlocProvider.of<FavoriteCubit>(
                                      context,
                                    ).listFavorit.any(
                                      (element) =>
                                          serverProviderModel?.id == element.id,
                                    )
                                    ? Icon(
                                      Icons.favorite,
                                      color: ColorManager.red,
                                    )
                                    : Icon(Icons.favorite_border),
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  '( ${serverProviderModel?.ratingsCount ?? 0} ${TextManager.evaluation} )',
                  style: FontManager.s8w400,
                ),
                SizedBox(width: 3),
                Text(
                  TextManager.evaluation,
                  style: FontManager.s11w400(color: ColorManager.black),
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
                    (context, index) =>
                        (serverProviderModel?.rating ?? 0) > index
                            ? Icon(
                              Icons.star,
                              size: 12,
                              color: ColorManager.gold,
                            )
                            : Icon(
                              Icons.star_border,
                              size: 12,
                              color: ColorManager.gold,
                            ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
