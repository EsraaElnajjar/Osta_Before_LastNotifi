import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
              child: SvgPicture.network(
                image,
                width: 36,
                height: 36,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
              ),
            ),
          ),
          SizedBox(
            width: 64,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 64,
                  child: Text(
                    text,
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
