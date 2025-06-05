import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/service_provider_screen/widget/container_comment.dart';
import 'package:osta_app/screen/service_provider_screen/widget/text_row_size14.dart';
import 'package:flutter/material.dart';

class Comments extends StatelessWidget {
  const Comments({super.key, required this.technician});
  final TechnicianProfile? technician;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(top: 10),
      shrinkWrap: true,
      itemCount: technician?.topReviews?.length ?? 0,
      itemBuilder:
          (context, index) => ContainerComment(
            child: Column(
              children: [
                TextRowSize14(
                  text: " ${technician?.topReviews?[index].name ?? ""}",
                  withOutPadding: true,
                ),
                Row(
                  children: [
                    Text(
                      "${technician?.rating ?? 0}",
                      style: FontManager.s13w400(),
                    ),
                    SizedBox(width: 5),
                    SizedBox(
                      height: 30,
                      child: ListView.builder(
                        itemCount: 5,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          if ((technician?.rating ?? 0) >= index) {
                            return Icon(
                              Icons.star,
                              color: ColorManager.gold,
                              size: 12,
                            );
                          } else {
                            return Icon(
                              Icons.star_border,
                              color: ColorManager.darkGrey2,
                              size: 12,
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: AssetImage(ImageManager.personLogo),
                          foregroundImage: NetworkImage(
                            Api.imagePath +
                                (technician?.topReviews?[index].profileImage ??
                                    ""),
                          ),
                          maxRadius: 18,
                          minRadius: 18,
                        ),
                        SizedBox(width: 3),
                        Column(
                          children: [
                            Text(
                              technician?.topReviews?[index].name ?? "",
                              style: FontManager.s14w800(),
                            ),
                            Row(
                              children: [
                                Icon(Icons.timer_outlined, size: 12),
                                SizedBox(width: 3),
                                Text(
                                  technician?.topReviews?[index].date ?? "",
                                  style: FontManager.s11w500(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              TextManager.rating,
                              style: FontManager.s11w400(),
                            ),
                            SizedBox(width: 3),
                            Text(
                              '${technician?.topReviews?[index].rating ?? 0}',
                              style: FontManager.s15w500(),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10,
                          child: ListView.builder(
                            padding: EdgeInsets.all(0),
                            itemCount: 5,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index2) {
                              if ((technician?.topReviews?[index].rating ??
                                      0) >=
                                  index2) {
                                return Icon(
                                  Icons.star,
                                  color: ColorManager.gold,
                                  size: 12,
                                );
                              } else {
                                return Icon(
                                  Icons.star_border,
                                  color: ColorManager.darkGrey2,
                                  size: 12,
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 1),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  technician?.topReviews?[index].review ?? "",
                  style: FontManager.s15w400(),
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
    );
  }
}
