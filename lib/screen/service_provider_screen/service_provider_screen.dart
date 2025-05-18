import 'package:osta_app/data/model/server_provider/server_provider_model.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/add_service.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/widget/comments.dart';
import 'package:osta_app/screen/service_provider_screen/widget/container_info.dart';
import 'package:osta_app/screen/service_provider_screen/widget/container_question.dart';
import 'package:osta_app/screen/service_provider_screen/widget/service_provider_info_image.dart';
import 'package:osta_app/screen/service_provider_screen/widget/text_row_size14.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ServiceProviderScreen extends StatelessWidget {
  const ServiceProviderScreen({super.key, this.serverProvider});
  final Technician? serverProvider;
  @override
  Widget build(BuildContext context) {
    var a = MediaQuery.sizeOf(context).width / 2 - 45;
    return ScreenApp(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ServiceProviderInfoImage(),
            ContainerInfo(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextRowSize14(text: 'أحمد احمد', withOutPadding: true),
                  Wrap(
                    direction: Axis.horizontal,
                    spacing: 5,
                    runSpacing: 5,
                    children: BlocProvider.of<HomeCubit>(
                      context,
                    ).toDoList(serverProvider),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: ColorManager.primary,
                        size: 15,
                      ),
                      Text(
                        'اللاذقية-شارع 8 اذار',
                        style: FontManager.s10w400(
                          color: ColorManager.darkGrey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            ContainerInfo(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextRowSize14(
                    text: TextManager.description,
                    withOutPadding: true,
                  ),
                  Text(
                    'شرح عن الخدمة شرح عن الخدمةشرح عن الخدمةشرح عن الخدمةشرح عن الخدمةشرح عن الخدمةشرح عن الخدمةشرح عن الخدمة شرح عن الخدمة شرح عن الخدمةشرح عن الخدمةشرح عن الخدمةشرح عن الخدمةشرح عن الخدمةشرح عن الخدمةشرح عن الخدمة',
                    style: FontManager.s10w400(color: ColorManager.darkGrey),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 40, right: 40, top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TextRowSize14(
                        text: TextManager.features,
                        withOutPadding: true,
                      ),
                      SizedBox(width: 5),
                      SvgPicture.asset(ImageManager.fire),
                    ],
                  ),
                  SizedBox(height: 10),
                  Wrap(
                    direction: Axis.horizontal,
                    spacing: 5,
                    runSpacing: 5,
                    children:
                        BlocProvider.of<HomeCubit>(
                          context,
                        ).notesListWithBorder(),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 40, right: 40, top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: a < 140 ? 140 : a,
                    height: 36,
                    child: ElevatedButton(
                      style: ButtonStyle(),
                      onPressed:
                          () => BlocProvider.of<HomeCubit>(
                            context,
                          ).addRequst(AddServiceScreen()),
                      child: Text(
                        TextManager.serviceRequest,
                        style: FontManager.s12w700(color: ColorManager.white),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: a < 140 ? 140 : a,
                    height: 36,
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          ColorManager.white,
                        ),
                        shape: WidgetStatePropertyAll(
                          ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: ColorManager.primary),
                          ),
                        ),
                      ),
                      onPressed:
                          () => BlocProvider.of<ServiceProviderCubit>(
                            context,
                          ).chatWithServiceProveder(1, "alaa", ""),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            ImageManager.chatPrimer,
                            height: 22,
                            width: 22,
                          ),
                          SizedBox(width: 5),
                          Text(
                            TextManager.contactMe,
                            style: FontManager.s12w700(
                              color: ColorManager.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            TextRowSize14(text: TextManager.commonQuestions),
            ContainerQuestion(
              question: 'هل تشمل الخدمة سعر فطع التبديل؟',
              answer:
                  'لا هذه الخدمة لا تشمل سعر قطع الصيانة ويتم تحديد ثمن القطع بعد التأكد من الجهاز وفحصه',
            ),
            Comments(),
            InkWell(
              onTap: () => BlocProvider.of<HomeCubit>(context).showAllComment(),
              child: Container(
                height: 32,
                width: 100,
                margin: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  border: Border.all(color: ColorManager.lightPrimary2),
                  borderRadius: BorderRadius.circular(4),
                  color: ColorManager.white,
                ),
                child: Center(
                  child: Row(
                    children: [
                      Text(
                        TextManager.allComments,
                        style: FontManager.s10w700(color: ColorManager.primary),
                      ),
                      Container(
                        padding: EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: ColorManager.primary,
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          color: ColorManager.white,
                          size: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
