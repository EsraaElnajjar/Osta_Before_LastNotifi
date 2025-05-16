import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/service_provider_screen/widget/container_comment.dart';
import 'package:osta_app/screen/service_provider_screen/widget/text_row_size14.dart';
import 'package:flutter/material.dart';

class Comments extends StatelessWidget {
  const Comments({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(top: 10),
      shrinkWrap: true,
      itemCount: 5,
      itemBuilder:
          (context, index) => ContainerComment(
            child: Column(
              children: [
                TextRowSize14(
                  text: "${TextManager.comment} 192",
                  withOutPadding: true,
                ),
                Row(
                  children: [
                    Text('4.5', style: FontManager.s13w400()),
                    SizedBox(width: 5),
                    SizedBox(
                      height: 30,
                      child: ListView.builder(
                        itemCount: 5,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder:
                            (context, index) => Icon(
                              Icons.star,
                              color: ColorManager.gold,
                              size: 12,
                            ),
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
                          foregroundImage: AssetImage(ImageManager.personLogo),
                          maxRadius: 18,
                          minRadius: 18,
                        ),
                        SizedBox(width: 3),
                        Column(
                          children: [
                            Text('أحمد الأحمد', style: FontManager.s14w800()),
                            Row(
                              children: [
                                Icon(Icons.timer_outlined, size: 12),
                                SizedBox(width: 3),
                                Text(
                                  '13 Sep, 2020',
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
                            Text('4.5', style: FontManager.s15w500()),
                          ],
                        ),
                        SizedBox(
                          height: 10,
                          child: ListView.builder(
                            padding: EdgeInsets.all(0),
                            itemCount: 5,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemBuilder:
                                (context, index) => Icon(
                                  Icons.star,
                                  color: ColorManager.gold,
                                  size: 10,
                                ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 1),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque malesuada eget vitae amet...',
                  style: FontManager.s15w400(),
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
    );
  }
}
