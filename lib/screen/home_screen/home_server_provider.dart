import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/widget/ads_widget.dart';
import 'package:osta_app/screen/home_screen/widget/appbar_home.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';

class HomeServerProvider extends StatelessWidget {
  const HomeServerProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenApp(
      isServiceProvider: true,
      withoutFloatingButton: true,
      appbar: appBarHome(context, hintSearchBox: "البحث في الطلبات"),
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 20, right: 20),
                child: AdsWidget(),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(top: 20, right: 20),
                child: Text('طلبات جديدة خاصة بك', style: FontManager.s18w700),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 185,
                width: MediaQuery.sizeOf(context).width,
                child: ListView.builder(
                  itemCount: 5,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return ServesProviderOrder(isFirst: true);
                    }
                    if (index == 4) {
                      return ServesProviderOrder(isLast: true);
                    }
                    return ServesProviderOrder();
                  },
                ),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 28,
                    width: 75,
                    child: ElevatedButton(
                      style: ButtonStyle(
                        padding: WidgetStatePropertyAll(EdgeInsets.zero),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: ColorManager.primary),
                          ),
                        ),
                        backgroundColor: WidgetStatePropertyAll(
                          ColorManager.primary,
                        ),
                      ),
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            TextManager.more,
                            style: FontManager.s12w400Wc(ColorManager.white),
                          ),
                          Icon(
                            Icons.keyboard_arrow_left,
                            color: ColorManager.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20, right: 20),
                child: Text('طلبات عامة', style: FontManager.s18w700),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 185,
                width: MediaQuery.sizeOf(context).width,
                child: ListView.builder(
                  itemCount: 5,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return ServesProviderOrder(isFirst: true);
                    }
                    if (index == 4) {
                      return ServesProviderOrder(isLast: true);
                    }
                    return ServesProviderOrder();
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20, right: 20),
                child: Text('أخر التقييمات', style: FontManager.s18w700),
              ),
              SizedBox(
                height: 131,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return CommentWidget(isFirst: true);
                    }
                    if (index == 4) {
                      return CommentWidget(isLast: true);
                    }
                    return CommentWidget();
                  },
                ),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 28,
                    width: 75,
                    child: ElevatedButton(
                      style: ButtonStyle(
                        padding: WidgetStatePropertyAll(EdgeInsets.zero),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: ColorManager.primary),
                          ),
                        ),
                        backgroundColor: WidgetStatePropertyAll(
                          ColorManager.primary,
                        ),
                      ),
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            TextManager.more,
                            style: FontManager.s12w400Wc(ColorManager.white),
                          ),
                          Icon(
                            Icons.keyboard_arrow_left,
                            color: ColorManager.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class CommentWidget extends StatelessWidget {
  const CommentWidget({super.key, this.isFirst, this.isLast});
  final bool? isFirst;
  final bool? isLast;

  @override
  Widget build(BuildContext context) {
    var margin = EdgeInsets.only(right: 10);
    if (isFirst == true) {
      margin = EdgeInsets.only(right: 20);
    }
    if (isLast == true) {
      margin = EdgeInsets.only(right: 10, left: 20);
    }
    return Container(
      padding: EdgeInsets.all(10),
      height: 131,
      width: MediaQuery.sizeOf(context).width - 40,
      margin: margin,
      decoration: BoxDecoration(
        color: ColorManager.primary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 20),
              SizedBox(width: 5),
              Text(
                'أحمد الأحمد',
                style: FontManager.s14w700(color: ColorManager.white),
              ),
            ],
          ),
          SizedBox(width: 30),
          Text(
            'خدمة رائعة واستجابة سريعة وسعر معقول!',
            overflow: TextOverflow.fade,
            style: FontManager.s12w400(color: ColorManager.inputText),
          ),
        ],
      ),
    );
  }
}

class ServesProviderOrder extends StatelessWidget {
  const ServesProviderOrder({super.key, this.isFirst, this.isLast});
  final bool? isFirst;
  final bool? isLast;
  @override
  Widget build(BuildContext context) {
    var margin = EdgeInsets.only(right: 10);
    if (isFirst == true) {
      margin = EdgeInsets.only(right: 20);
    }
    if (isLast == true) {
      margin = EdgeInsets.only(right: 10, left: 20);
    }
    return Container(
      margin: margin,
      padding: EdgeInsets.all(15),
      width: 330,
      height: 185,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: ColorManager.lightGrey,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: ColorManager.lightPrimary4,
              borderRadius: BorderRadius.circular(3),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "صيانة غسالة",
                  style: FontManager.s12w400(color: ColorManager.primary),
                ),
                SizedBox(width: 5),
              ],
            ),
          ),
          Container(
            height: 44,
            padding: EdgeInsets.all(5),
            margin: EdgeInsets.only(top: 8, bottom: 5),
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج لفني يستطيع فحصها الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج",
              overflow: TextOverflow.fade,
              style: FontManager.s8w400,
            ),
          ),
          Row(
            children: [
              Icon(
                Icons.attachment_outlined,
                color: ColorManager.primary,
                size: 10,
              ),
              Text(
                "3 ${TextManager.attachedFiles}",
                style: FontManager.s8w400wC(color: ColorManager.primary),
              ),
            ],
          ),
          SizedBox(height: 3),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: ColorManager.textHint2,
                size: 10,
              ),
              Text("اللاذقية-شارع 8 اذار", style: FontManager.s8w400),
            ],
          ),
          SizedBox(height: 3),
          Text("اسم العميل", style: FontManager.s12w700()),
          SizedBox(height: 5),
          SizedBox(
            width: 142,
            height: 27,
            child: ElevatedButton(
              onPressed: () {},
              child: Text(
                TextManager.viewDetails,
                style: FontManager.s12w700(color: ColorManager.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
