import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AbutUs extends StatelessWidget {
  const AbutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        leading: LeadingButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(TextManager.aboutOsta, style: FontManager.s14w700()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RowTitle(title: "أوسطة"),
              RowBody(
                text:
                    "*أوسطة* هو تطبيق مبتكر يهدف إلى ربط الفنيين والمهنيين في مختلف المجالات مع العملاء بسهولة وفعالية. يقدم التطبيق منصة موثوقة لعرض المهارات والخدمات، مما يتيح للمستخدمين البحث عن متخصصين في المجالات المطلوبة والوصول إليهم بشكل مباشر.",
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [SvgPicture.asset(ImageManager.aboutUs1)],
              ),
              RowTitle(title: "الميزات الرئيسية:"),
              RowBodyWithBold(
                title: "بحث دقيق:",
                text: "ابحث عن الفنيين المهرة حسب التخصص والموقع الجغرافي",
              ),
              RowBodyWithBold(
                title: "تقييمات ومراجعات:",
                text: " اقرأ تقييمات وآراء العملاء السابقين قبل اتخاذ القرار.",
              ),
              RowBodyWithBold(
                title: "إدارة العروض:",
                text: "قدم عروضك أو اعثر على العروض المناسبة لك بكل سهولة",
              ),
              RowBodyWithBold(
                title: "دعم 24/7:",
                text: "فريق دعم متاح دائمًا للمساعدة في أي استفسار أو مشكلة.",
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [SvgPicture.asset(ImageManager.aboutUs2)],
              ),
              RowTitle(title: "كيف يعمل التطبيق؟"),
              RowBody(
                text: '''
          1. قم بإنشاء حسابك وملفك الشخصي.
          2. تصفح العروض أو ابحث عن فنيين حسب التخصص.
          3. تواصل مع المهنيين مباشرةً واطلب خدماتهم.
          4. قم بتقييم الخدمة بعد إتمام المهمة.
          ''',
              ),
              Text(
                "أوسطة هو الحل الأمثل لكل من يبحث عن فني محترف أو محترف يرغب في توسيع شبكة عملائه.",
                style: FontManager.s10w400(color: ColorManager.black),
                overflow: TextOverflow.fade,
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class RowTitle extends StatelessWidget {
  const RowTitle({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Text(
          title,
          style: FontManager.s14w700(color: ColorManager.primary),
          overflow: TextOverflow.fade,
        ),
        SizedBox(height: 5),
      ],
    );
  }
}

class RowBody extends StatelessWidget {
  const RowBody({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: FontManager.s10w400(color: ColorManager.textHint2),
          overflow: TextOverflow.fade,
        ),
        SizedBox(height: 20),
      ],
    );
  }
}

class RowBodyWithBold extends StatelessWidget {
  const RowBodyWithBold({super.key, required this.title, required this.text});
  final String title;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(title, style: FontManager.s10w700(color: ColorManager.black)),
            Text(
              text,
              style: FontManager.s10w400(color: ColorManager.textHint2),
              overflow: TextOverflow.fade,
            ),
          ],
        ),
        SizedBox(height: 5),
      ],
    );
  }
}
