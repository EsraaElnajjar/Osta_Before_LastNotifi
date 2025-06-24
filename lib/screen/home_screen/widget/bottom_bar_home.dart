import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/widget/bottom_bar_botten.dart';
import 'package:flutter/material.dart';

class BottomBarHome extends StatelessWidget {
  const BottomBarHome({super.key, this.isServiceProvider});
  final bool? isServiceProvider;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            BottomBarBotten(
              icon: Icons.home,
              order: 0,
              text: TextManager.primaryPage,
            ),
            BottomBarBotten(
              isServiceProvider: isServiceProvider,
              icon: Icons.apps,
              order: 1,
              text:
                  isServiceProvider ?? false
                      ? "التقييمات"
                      : TextManager.categories,
            ),
            BottomBarBotten(
              icon: Icons.shopping_cart_outlined,
              order: 2,
              text: TextManager.orders,
            ),
            Visibility(
              visible: !(isServiceProvider ?? false),
              child: BottomBarBotten(
                icon: Icons.favorite_border_outlined,
                order: 3,
                text: TextManager.favorite,
              ),
            ),
            BottomBarBotten(
              icon: Icons.person_2_outlined,
              order: 4,
              text: TextManager.setting,
            ),
          ],
        ),
      ),
    );
  }
}
