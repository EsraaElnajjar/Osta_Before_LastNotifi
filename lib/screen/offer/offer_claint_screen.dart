import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/offer/widget/order_widget.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfferClaintScreen extends StatelessWidget {
  const OfferClaintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenApp(
      appbar: offerAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            OrderWidget(
              catygory: "صيانة غسالة",
              ditals:
                  'الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج لفني يستطيع فحصها الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج',
              location: "اللاذقية-شارع 8 اذار",
              media: 3,
              nameOrNumOrder: "أحمد الأحمد",
              offer: false,
              state: false,
              subCategory: "صيانة غسالة",
            ),
            OrderWidget(
              catygory: "صيانة غسالة",
              ditals:
                  'الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج لفني يستطيع فحصها الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج',
              location: "اللاذقية-شارع 8 اذار",
              media: 3,
              nameOrNumOrder: "يوجد 3 عروض مقدمة",
              offer: true,
              state: false,
              subCategory: "صيانة غسالة",
            ),
            OrderWidget(
              catygory: "صيانة غسالة",
              ditals:
                  'الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج لفني يستطيع فحصها الغسالة لا تعمل أظن أنها تحتاج لتبديل قطعة معينة داخلية أحتاج',
              location: "اللاذقية-شارع 8 اذار",
              media: 3,
              nameOrNumOrder: "يوجد 3 عروض مقدمة",
              offer: false,
              state: true,
              subCategory: "صيانة غسالة",
            ),
          ],
        ),
      ),
    );
  }
}

AppBar offerAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: ColorManager.lightGrey,
    leading: LeadingButton(),
    actions: [
      InkWell(
        onTap: () => BlocProvider.of<OfferCubit>(context).offerFilter(),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Icon(Icons.filter_list, color: ColorManager.lightPrimary),
              SizedBox(width: 5),
              Text(TextManager.filter, style: FontManager.s12w700()),
            ],
          ),
        ),
      ),
    ],
  );
}
