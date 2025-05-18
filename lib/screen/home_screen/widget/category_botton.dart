import 'package:cached_network_image/cached_network_image.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';

class CategoryBotton extends StatelessWidget {
  const CategoryBotton({
    super.key,
    required this.press,
    required this.image,
    required this.text,
  });
  final void Function()? press;
  final String text;
  final String image;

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
              borderRadius: BorderRadius.circular(10),
              color: ColorManager.lightGrey,
            ),
            //صورة من api
            child: Center(
              child: CachedNetworkImage(
                imageUrl: image,
                width: 45,
                height: 45,
                errorWidget: (context, error, stackTrace) => Icon(Icons.error),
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
