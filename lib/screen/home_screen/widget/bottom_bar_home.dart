import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/widget/bottom_bar_botten.dart';
import 'package:flutter/material.dart';

class BottomBarHome extends StatelessWidget {
  const BottomBarHome({super.key});
  @override
  Widget build(BuildContext context) {
    var storage = GetStorage();
    bool isServiceProvider = storage.read('type') == 'technical';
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
              icon: isServiceProvider ? Icons.chat_outlined : Icons.apps,
              order: 1,
              text: isServiceProvider ? "المحادثات" : TextManager.categories,
            ),
            BottomBarBotten(
              icon: Icons.shopping_cart_outlined,
              order: 2,
              text: TextManager.orders,
            ),
            Visibility(
              visible: !isServiceProvider,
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
