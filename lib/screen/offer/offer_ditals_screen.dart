import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/order/cubit/order_cubit.dart';
import 'package:osta_app/data/models/order/order_details.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/chat/chat_screen.dart';
import 'package:osta_app/screen/chat/widget/chat_person_widget.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/offer/widget/order_widget.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OfferDitalsScreen extends StatelessWidget {
  const OfferDitalsScreen({
    super.key,
    required this.withOffer,
    this.isServerProveder,
    required this.id,
  });
  final bool withOffer;
  final bool? isServerProveder;
  final int id;
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: BlocProvider.of<OrderCubit>(context).getOrderDetails(id),
      builder: (context, snapshot) {
        return Skeletonizer(
          enabled: snapshot.connectionState == ConnectionState.waiting,
          child: DitalsBody(
            isServerProveder: isServerProveder,
            withOffer: withOffer,
            order: snapshot.data,
          ),
        );
      },
    );
  }
}

class DitalsBody extends StatelessWidget {
  const DitalsBody({
    super.key,
    required this.isServerProveder,
    required this.withOffer,
    this.order,
  });

  final bool? isServerProveder;
  final bool withOffer;
  final OrderDetails? order;
  @override
  Widget build(BuildContext context) {
    return ScreenApp(
      appbar: AppBar(
        leading: LeadingButton(),
        actions: [
          IconButton(
            onPressed:
                () => BlocProvider.of<OfferCubit>(
                  context,
                ).sendReport(order?.data.id ?? -1),
            icon: Icon(Icons.report_outlined, color: ColorManager.primary),
          ),
        ],
      ),
      withoutFloatingButton: true,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      isServerProveder ?? false
                          ? RowOfferServiesCategory(
                            catygory:
                                order
                                    ?.data
                                    .category
                                    .translations
                                    .firstOrNull
                                    ?.name ??
                                "",
                            subCategory:
                                order
                                    ?.data
                                    .orderSubservices
                                    .firstOrNull
                                    ?.subcategory
                                    .translations
                                    .firstOrNull
                                    ?.name ??
                                "",
                            ditals: order?.data.details ?? "",
                          )
                          : RowOfferCategory(
                            color: ColorManager.lightGrey,
                            catygory:
                                order
                                    ?.data
                                    .category
                                    .translations
                                    .firstOrNull
                                    ?.name ??
                                "",
                            subCategory:
                                order
                                    ?.data
                                    .orderSubservices
                                    .firstOrNull
                                    ?.subcategory
                                    .translations
                                    .firstOrNull
                                    ?.name ??
                                "",
                            state: order?.data.status ?? "",
                            ditals: order?.data.details ?? "",
                          ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          SvgPicture.asset(ImageManager.attach),
                          Text(
                            "${order?.data.orderImages.length} ${TextManager.attachedFiles}",
                            style: FontManager.s10w400(
                              color: ColorManager.primary,
                            ),
                          ),
                        ],
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: order?.data.orderImages.length ?? 0,
                        itemBuilder:
                            (context, index) => ImageFile(
                              url:
                                  (Api.imagePath +
                                      (order
                                              ?.data
                                              .orderImages[index]
                                              .imagePath ??
                                          "")),
                            ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  child: Builder(
                    builder: (context) {
                      if (isServerProveder ?? false) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            width: MediaQuery.sizeOf(context).width - 40,
                            height: MediaQuery.sizeOf(context).width - 40,
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: ColorManager.primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: GoogleMap(
                              mapToolbarEnabled: false,
                              compassEnabled: false,
                              liteModeEnabled: false,
                              indoorViewEnabled: false,
                              initialCameraPosition: CameraPosition(
                                target: LatLng(
                                  order?.data.lat ?? 35,
                                  order?.data.long ?? 38.5,
                                ),
                                zoom: order?.data.lat != null ? 8 : 6,
                              ),
                            ),
                          ),
                        );
                      } else {
                        if (withOffer) {
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      "${TextManager.youHave} ${order?.data.offers.length ?? 0} ${TextManager.pendingOffer}",
                                      style: FontManager.s12w700(
                                        color: ColorManager.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ChatPersonWidget(),
                              ChatPersonWidget(),
                            ],
                          );
                        } else {
                          return ServiceProviderCard(
                            withOutAddOrder: true,
                            serverProviderModel: order?.data.technician,
                          );
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Column(
              children: [
                SizedBox(
                  width: MediaQuery.sizeOf(context).width - 80,
                  height: 32,
                  child: ElevatedButton(
                    onPressed:
                        () => ChatScreen(
                          userId: order?.data.technicianId ?? -1,
                          userName: order?.data.technician.name ?? "",
                          userImage: order?.data.technician.profileImage ?? "",
                        ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          ImageManager.chat,
                          height: 18,
                          width: 18,
                        ),
                        SizedBox(width: 10),
                        Text(
                          TextManager.chats,
                          style: FontManager.s10w700(color: ColorManager.white),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: MediaQuery.sizeOf(context).width - 80,
                  height: 32,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        ColorManager.lightPrimary4,
                      ),
                    ),
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.cancel_outlined,
                          size: 18,
                          color: ColorManager.primary,
                        ),
                        SizedBox(width: 10),
                        Text(
                          TextManager.cancelRequest,
                          style: FontManager.s10w700(
                            color: ColorManager.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ImageFile extends StatelessWidget {
  const ImageFile({super.key, required this.url});
  final String url;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:
          () => BlocProvider.of<OfferCubit>(
            context,
          ).showImageNetwork(context, url),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        child: Row(
          children: [
            SvgPicture.asset(ImageManager.fileIcon),
            Text(
              url.substring(url.lastIndexOf("/")),
              style: FontManager.s10w400(color: ColorManager.black),
            ),
          ],
        ),
      ),
    );
  }
}
