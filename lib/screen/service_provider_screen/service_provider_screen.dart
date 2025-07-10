import 'package:get/get.dart';
import 'package:osta_app/data/models/technicians/technicians_controller.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/review/review_screen.dart';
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
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ServiceProviderScreen extends StatelessWidget {
  const ServiceProviderScreen({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    var a = MediaQuery.sizeOf(context).width / 2 - 45;
    return ScreenApp(
      body: SingleChildScrollView(
        child: FutureBuilder(
          future: TechniciansController().getProfileById(id),
          initialData: null,
          builder: (context, snapshot) {
            var data = snapshot.data;
            return Skeletonizer(
              enabled: snapshot.connectionState == ConnectionState.waiting,
              child: Column(
                children: [
                  ServiceProviderInfoImage(serviseProviderModel: data),
                  ContainerInfo(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextRowSize14(
                          text: data?.name ?? "",
                          withOutPadding: true,
                        ),
                        Wrap(
                          direction: Axis.horizontal,
                          spacing: 5,
                          runSpacing: 5,
                          children: BlocProvider.of<HomeCubit>(
                            context,
                          ).toDoList(data),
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
                              data?.address ?? "",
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
                          data?.description ?? "",
                          style: FontManager.s10w400(
                            color: ColorManager.darkGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 40,
                      right: 40,
                      top: 20,
                    ),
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
                          children: BlocProvider.of<HomeCubit>(
                            context,
                          ).notesList(data),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 40,
                      right: 40,
                      top: 15,
                    ),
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
                                ).addRequst(
                                  AddServiceScreen(ticnecal: data),
                                  context,
                                ),
                            child: Text(
                              TextManager.serviceRequest,
                              style: FontManager.s12w700(
                                color: ColorManager.white,
                              ),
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
                                ).chatWithServiceProveder(
                                  data?.userId ?? -1,
                                  data?.name ?? "",
                                  data?.profileImage ?? "",
                                  true,
                                  data?.id ?? -1,
                                ),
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
                  ContainerQuestion(technician: data),
                  Comments(technician: data),
                  InkWell(
                    onTap: () => getTo(ReviewScreen(userId: data?.id)),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      height: 32,
                      width: 120,
                      margin: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: ColorManager.lightPrimary2),
                        borderRadius: BorderRadius.circular(4),
                        color: ColorManager.white,
                      ),
                      child: Center(
                        child: Row(
                          children: [
                            SizedBox(width: 5,),
                            Text(
                              TextManager.allComments,
                              style: FontManager.s10w700(
                                color: ColorManager.primary,
                              ),
                            ),
                            SizedBox(width: 8,),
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
            );
          },
        ),
      ),
    );
  }
}
