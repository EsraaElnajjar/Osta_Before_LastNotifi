import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/order/cubit/order_cubit.dart';
import 'package:osta_app/data/models/order/order_details.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/chat/chat_screen.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/offer/widget/order_widget.dart';
import 'package:osta_app/screen/widget/leading_button.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OfferDitalsScreen extends StatefulWidget {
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
  State<OfferDitalsScreen> createState() => _OfferDitalsScreenState();
}

class _OfferDitalsScreenState extends State<OfferDitalsScreen> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: BlocProvider.of<OrderCubit>(context).getOrderDetails(widget.id),
      builder: (context, snapshot) {
        return Skeletonizer(
          enabled: snapshot.connectionState == ConnectionState.waiting,
          child: DitalsBody(
            isServerProveder: widget.isServerProveder,
            withOffer: widget.withOffer,
            order: snapshot.data,
          ),
        );
      },
    );
  }
}

class DitalsBody extends StatefulWidget {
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
  State<DitalsBody> createState() => _DitalsBodyState();
}

class _DitalsBodyState extends State<DitalsBody> {
  bool isLoading = false;
  Set<int> hiddenOfferIds = {};
  late OrderDetails? order;
  @override
  void initState() {
    super.initState();
    order = widget.order;
  }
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
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          widget.isServerProveder ?? false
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
                          if (widget.isServerProveder ?? false) {
                            var storage = GetStorage();
                            var tId = storage.read('tId');
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width - 40,
                                    height:
                                        MediaQuery.sizeOf(context).width - 40,
                                    padding: EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      color: ColorManager.primary,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: GoogleMap(
                                      markers: {
                                        Marker(
                                          markerId: MarkerId('order'),
                                          position: LatLng(
                                            order?.data.lat ?? 35,
                                            order?.data.long ?? 38.5,
                                          ),
                                        ),
                                      },
                                      mapToolbarEnabled: false,
                                      compassEnabled: false,
                                      liteModeEnabled: false,
                                      indoorViewEnabled: false,
                                      myLocationButtonEnabled: true,
                                      myLocationEnabled: true,
                                      initialCameraPosition: CameraPosition(
                                        target: LatLng(
                                          order?.data.lat ?? 35,
                                          order?.data.long ?? 38.5,
                                        ),
                                        zoom: order?.data.lat != null ? 16 : 6,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Visibility(
                                    visible:
                                        (widget.withOffer &&
                                            !(order?.data.offers.any(
                                                  (element) =>
                                                      element.technicianId ==
                                                      tId,
                                                ) ??
                                                false)),
                                    child: SizedBox(
                                      height: 32,
                                      width:
                                          MediaQuery.sizeOf(context).width - 80,
                                      child: ElevatedButton(
                                        style: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                                ColorManager.lightPrimary4,
                                              ),
                                        ),
                                        onPressed:
                                            () => BlocProvider.of<OfferCubit>(
                                              context,
                                            ).sendOffer(order?.data.id),

                                        child: Text(
                                          'إرسال عرض',
                                          style: FontManager.s14w700(
                                            color: ColorManager.primary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            if (widget.withOffer) {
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
                                  ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: order?.data.offers.length ?? 0,
                                    itemBuilder: (
                                      BuildContext context,
                                      int index,
                                    ) {
                                      final offerId = order?.data.offers[index].id;
                                      final showButtons = order?.data.offers[index].status == 'pending';
                                      return InkWell(
                                        onTap: () {
                                          getTo(
                                            ChatScreen(
                                              withUserId: true,
                                              userId:
                                              order
                                                      ?.data
                                                      .offers[index]
                                                      .technician
                                                      .userId ??
                                                  -1,
                                            ),
                                          );
                                        },
                                        child: Column(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 10,
                                                left: 10,
                                                right: 10,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      CircleAvatar(
                                                        backgroundImage: NetworkImage(
                                                          Api.imagePath +
                                                              (order
                                                                      ?.data
                                                                      .offers[index]
                                                                      .technician
                                                                      .profileImage ??
                                                                  ""),
                                                        ),
                                                        onBackgroundImageError:
                                                            (
                                                              exception,
                                                              stackTrace,
                                                            ) => AssetImage(
                                                              ImageManager
                                                                  .personLogo,
                                                            ),
                                                        maxRadius: 25,
                                                        minRadius: 25,
                                                      ),
                                                      SizedBox(width: 10),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            order
                                                                    ?.data
                                                                    .offers[index]
                                                                    .technician
                                                                    .user
                                                                    .name ??
                                                                "مستخدم بدون اسم",
                                                            style:
                                                                FontManager.s14w400(),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                          Text(
                                                            "اضغط لتواصل مع الفني",
                                                            style: FontManager.s12w400(
                                                              color:
                                                                  ColorManager
                                                                      .textHint2,
                                                            ),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Text(
                                                        DateFormat(
                                                          'yyyy/MM/dd',
                                                        ).format(
                                                          DateTime.parse(
                                                            order
                                                                    ?.data
                                                                    .offers[index]
                                                                    .createdAt
                                                                    .toString() ??
                                                                DateTime.now()
                                                                    .toString(),
                                                          ),
                                                        ),
                                                      ),
                                                      Icon(
                                                        Icons.arrow_forward_ios,
                                                        size: 15,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            Visibility(
                                              // visible:
                                              // order?.data.status ==
                                              //     'pending',
                                            visible:showButtons,
                                              child: SizedBox(
                                                height: 25,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceAround,
                                                  children: [
                                                    ElevatedButton(
                                                      style: ButtonStyle(
                                                        fixedSize:
                                                            WidgetStatePropertyAll(
                                                              Size(
                                                                MediaQuery.sizeOf(
                                                                          context,
                                                                        ).width /
                                                                        2 -
                                                                    10,
                                                                25,
                                                              ),
                                                            ),
                                                      ),
                                      //                         onPressed: () async {
                                      // final offerId = order?.data.offers[index].id;
                                      // final orderId = order?.data.id;
                                      // if (offerId == null || orderId == null) return;
                                      //
                                      // final accepted = await BlocProvider.of<OfferCubit>(context).requestAccept(offerId, true);
                                      // if (accepted) {
                                      // final updatedOrder = await BlocProvider.of<OrderCubit>(context).getOrderDetails(orderId);
                                      // setState(() {
                                      // order = updatedOrder;
                                      // });
                                      // }
                                      // },
                                                      onPressed: isLoading ? null : () async {
                                                        setState(() => isLoading = true);

                                                        final offerId = order?.data.offers[index].id;
                                                        final orderId = order?.data.id;
                                                        if (offerId == null || orderId == null) {
                                                          setState(() => isLoading = false);
                                                          return;
                                                        }

                                                        final accepted = await BlocProvider.of<OfferCubit>(context).requestAccept(offerId, true);
                                                        if (accepted) {
                                                          final updatedOrder = await BlocProvider.of<OrderCubit>(context).getOrderDetails(orderId);
                                                          setState(() {
                                                            order = updatedOrder;
                                                            isLoading = false;
                                                          });
                                                        } else {
                                                          setState(() => isLoading = false);
                                                        }
                                                      },
                                                      child: Text(
                                                        'قبول',
                                                        style:
                                                            FontManager.s14w700(
                                                              color:
                                                                  ColorManager
                                                                      .white,
                                                            ),
                                                      ),
                                                    ),
                                                    ElevatedButton(
                                                      style: ButtonStyle(
                                                        backgroundColor:
                                                            WidgetStatePropertyAll(
                                                              ColorManager
                                                                  .lightPrimary2,
                                                            ),
                                                        fixedSize:
                                                            WidgetStatePropertyAll(
                                                              Size(
                                                                MediaQuery.sizeOf(
                                                                          context,
                                                                        ).width /
                                                                        2 -
                                                                    10,
                                                                25,
                                                              ),
                                                            ),
                                                      ),
                                                      // onPressed: () async {
                                                      //   final offerId = order?.data.offers[index].id;
                                                      //   final orderId = order?.data.id;
                                                      //   if (offerId == null || orderId == null) return;
                                                      //
                                                      //   final rejected = await BlocProvider.of<OfferCubit>(context).requestAccept(
                                                      //     offerId,
                                                      //     false,
                                                      //   );
                                                      //
                                                      //   if (rejected) {
                                                      //     final updatedOrder = await BlocProvider.of<OrderCubit>(context).getOrderDetails(orderId);
                                                      //     setState(() {
                                                      //       order = updatedOrder;
                                                      //       //order?.data.offers.removeWhere((e) => e.id == offerId);
                                                      //     });
                                                      //   }
                                                      //
                                                      // },
                                                      onPressed: isLoading ? null : () async {
                                                        setState(() => isLoading = true);

                                                        final offerId = order?.data.offers[index].id;
                                                        final orderId = order?.data.id;
                                                        if (offerId == null || orderId == null) {
                                                          setState(() => isLoading = false);
                                                          return;
                                                        }

                                                        final rejected = await BlocProvider.of<OfferCubit>(context).requestAccept(offerId, false);
                                                        if (rejected) {
                                                          final updatedOrder = await BlocProvider.of<OrderCubit>(context).getOrderDetails(orderId);
                                                          setState(() {
                                                            order = updatedOrder;
                                                          });
                                                        }

                                                        setState(() => isLoading = false);
                                                      },
                                                      child: Text(
                                                        'رفض',
                                                        style:
                                                            FontManager.s14w700(
                                                              color:
                                                                  ColorManager
                                                                      .primary,
                                                            ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Divider(),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              );
                            } else {
                              var serverProvider =
                                  BlocProvider.of<HomeCubit>(context)
                                      .listServerProviderByRate
                                      .where(
                                        (element) =>
                                            element.id ==
                                                order?.data.technicianId,
                                      )
                                      .singleOrNull;
                              return ServiceProviderCard(
                                withOutAddOrder: true,
                                serverProviderModel: serverProvider,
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
                        // onPressed: () {
                        //   var storage = GetStorage();
                        //   var type = storage.read('type');
                        //   print('Clientttttttttttttttttttttt ID: ${order?.data.clientId}');
                        //   print('Tech Userrrrrrrrrrrrrrr ID: ${order?.data.technician?.userId}');
                        //   getTo(
                        //     type == 'client'
                        //         ? ChatScreen(
                        //           withUserId: true,
                        //           userId: order?.data.technician?.userId ?? -1,
                        //         )
                        //         : ChatScreen(
                        //           withUserId: true,
                        //           userId: order?.data.clientId ?? -1,
                        //         ),
                        //   );
                        // },
                        onPressed: () {
                          var storage = GetStorage();
                          var type = storage.read('type');
                          int? userId = type == 'client'
                              ? order?.data.technician?.userId
                              : order?.data.clientId;

                          print("🔍 Navigating to ChatScreen with userId: $userId");

                          if (userId != null && userId != -1) {
                            Get.to(() => ChatScreen(
                              withUserId: true,
                              userId: userId,
                            ));
                          } else {
                            print("⚠️ userId is null or invalid");
                            Get.snackbar("خطأ", "لا يمكن بدء المحادثة، البيانات غير مكتملة");
                          }
                        },
                        // onPressed: () {
                        //   var storage = GetStorage();
                        //   var type = storage.read('type');
                        //   int? userId;
                        //   print("📋 All offers:");
                        //   order?.data.offers.forEach((offer) {
                        //     print("➡️ offer.status: ${offer.status}");
                        //   });
                        //
                        //   if (type == 'client') {
                        //     final acceptedOffer = order?.data.offers.firstWhereOrNull(
                        //           (offer) => offer.status == 'accepted',
                        //     );
                        //     print("✅ acceptedOffer: $acceptedOffer");
                        //     print("👤 technician: ${acceptedOffer?.technician}");
                        //     print("🆔 technician.userId: ${acceptedOffer?.technician?.userId}");
                        //     userId = acceptedOffer?.technician?.userId;
                        //   } else {
                        //     userId = order?.data.clientId;
                        //   }
                        //   print('📌 userId = $userId');
                        //   if (userId != null && userId != -1) {
                        //     getTo(
                        //       ChatScreen(
                        //         withUserId: true,
                        //         userId: userId,
                        //       ),
                        //     );
                        //   } else {
                        //     Get.snackbar("خطأ", "لا يمكن بدء المحادثة، البيانات غير مكتملة");
                        //   }
                        // },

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
                              style: FontManager.s10w700(
                                color: ColorManager.white,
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
