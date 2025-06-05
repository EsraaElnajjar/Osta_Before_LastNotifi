import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';
import 'package:osta_app/data/models/order/cubit/order_cubit.dart';
import 'package:osta_app/data/models/order/review.dart';
import 'package:osta_app/data/models/order/order_ticnical.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/screen/home_screen/widget/ads_widget.dart';
import 'package:osta_app/screen/home_screen/widget/appbar_home.dart';
import 'package:osta_app/screen/offer/offer_ditals_screen.dart';
import 'package:osta_app/screen/review/review_screen.dart';
import 'package:osta_app/screen/widget/screen_app.dart';
import 'package:flutter/material.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:skeletonizer/skeletonizer.dart';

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
                child: AdsWidget(type: 'all'),
              ),
              TicnicalOrder(),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     SizedBox(
              //       height: 28,
              //       width: 75,
              //       child: ElevatedButton(
              //         style: ButtonStyle(
              //           padding: WidgetStatePropertyAll(EdgeInsets.zero),
              //           shape: WidgetStatePropertyAll(
              //             RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(8),
              //               side: BorderSide(color: ColorManager.primary),
              //             ),
              //           ),
              //           backgroundColor: WidgetStatePropertyAll(
              //             ColorManager.primary,
              //           ),
              //         ),
              //         onPressed: () {},
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.spaceAround,
              //           children: [
              //             Text(
              //               TextManager.more,
              //               style: FontManager.s12w400Wc(ColorManager.white),
              //             ),
              //             Icon(
              //               Icons.keyboard_arrow_left,
              //               color: ColorManager.white,
              //             ),
              //           ],
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              TicnicalPublicOrder(),
              RivewOrder(),
            ],
          ),
        ),
      ),
    );
  }
}

class RivewOrder extends StatelessWidget {
  const RivewOrder({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20, right: 20),
          child: Text('أخر التقييمات', style: FontManager.s18w700),
        ),
        FutureBuilder(
          future: BlocProvider.of<OrderCubit>(context).getReview(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done &&
                (snapshot.data?.data.comments.isEmpty ?? true)) {
              return Center(child: Text('لا يوجد مراجعات لعرضها'));
            }
            return Skeletonizer(
              enabled: snapshot.connectionState == ConnectionState.waiting,
              child: SizedBox(
                height: 131,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: snapshot.data?.data.comments.length ?? 1,
                  itemBuilder: (context, index) {
                    if (snapshot.data?.data.comments.isEmpty ?? false) {
                      return Center(child: Text('لا يوجد تقييمات لعرضها!'));
                    }
                    if (index == 0) {
                      return CommentWidget(
                        isFirst: true,
                        review: snapshot.data,
                        index: index,
                      );
                    }
                    if (index == 4) {
                      return CommentWidget(
                        isLast: true,
                        review: snapshot.data,
                        index: index,
                      );
                    }
                    return CommentWidget(review: snapshot.data, index: index);
                  },
                ),
              ),
            );
          },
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
                  backgroundColor: WidgetStatePropertyAll(ColorManager.primary),
                ),
                onPressed: () => getTo(ReviewScreen()),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      TextManager.more,
                      style: FontManager.s12w400Wc(ColorManager.white),
                    ),
                    Icon(Icons.keyboard_arrow_left, color: ColorManager.white),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
      ],
    );
  }
}

class TicnicalPublicOrder extends StatelessWidget {
  const TicnicalPublicOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20, right: 20),
          child: Text('طلبات عامة', style: FontManager.s18w700),
        ),
        SizedBox(height: 20),
        FutureBuilder(
          future: BlocProvider.of<OrderCubit>(context).getPublicOrder(context),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done &&
                (snapshot.data?.isEmpty ?? true)) {
              return Center(child: Text('لا يوجد طلبات لعرضها'));
            }
            return SizedBox(
              height: 190,
              width: MediaQuery.sizeOf(context).width,
              child: Skeletonizer(
                enabled: snapshot.connectionState == ConnectionState.waiting,
                child: ListView.builder(
                  itemCount: snapshot.data?.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return ServesProviderOrder(
                        isFirst: true,
                        order: snapshot.data?[index],
                        withOffer: true,
                      );
                    }
                    if (index == (snapshot.data?.length ?? 0 - 1)) {
                      return ServesProviderOrder(
                        isLast: true,
                        order: snapshot.data?[index],
                        withOffer: true,
                      );
                    }
                    return ServesProviderOrder(
                      order: snapshot.data?[index],
                      withOffer: true,
                    );
                  },
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class TicnicalOrder extends StatelessWidget {
  const TicnicalOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(top: 20, right: 20),
          child: Text('طلبات جديدة خاصة بك', style: FontManager.s18w700),
        ),
        SizedBox(height: 20),
        SizedBox(
          height: 190,
          width: MediaQuery.sizeOf(context).width,
          child: FutureBuilder(
            future: BlocProvider.of<OrderCubit>(context).getMyOrder(context),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done &&
                  snapshot.data!.isEmpty) {
                return Center(child: Text('لا يوجد طلبات لعرضها'));
              }
              return Skeletonizer(
                enabled: snapshot.connectionState == ConnectionState.waiting,
                child: ListView.builder(
                  itemCount: snapshot.data?.length ?? 5,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return ServesProviderOrder(
                        isFirst: true,
                        order: snapshot.data?[index],
                      );
                    }
                    if (index == 4) {
                      return ServesProviderOrder(
                        isLast: true,
                        order: snapshot.data?[index],
                      );
                    }
                    return ServesProviderOrder(order: snapshot.data?[index]);
                  },
                ),
              );
            },
          ),
        ),
        SizedBox(height: 15),
      ],
    );
  }
}

class CommentWidget extends StatelessWidget {
  const CommentWidget({
    super.key,
    this.isFirst,
    this.isLast,
    this.review,
    required this.index,
  });
  final bool? isFirst;
  final bool? isLast;
  final Review? review;
  final int? index;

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
              CircleAvatar(
                foregroundImage: NetworkImage(
                  Api.imagePath +
                      (review?.data.comments[index ?? 0].client.profileImage ??
                          ""),
                ),
                onForegroundImageError:
                    (exception, stackTrace) =>
                        AssetImage(ImageManager.profileEmpty),
                backgroundImage: AssetImage(ImageManager.profileEmpty),
                radius: 20,
              ),
              SizedBox(width: 5),
              Text(
                review?.data.comments[index!].client.name ??
                    "${review?.data.comments[index!].client.phone.substring(0, 7)}XXX",
                style: FontManager.s14w700(color: ColorManager.white),
              ),
            ],
          ),
          SizedBox(width: 30),
          Text(
            review?.data.comments[index!].review ?? "",
            overflow: TextOverflow.fade,
            style: FontManager.s12w400(color: ColorManager.inputText),
          ),
        ],
      ),
    );
  }
}

class ServesProviderOrder extends StatelessWidget {
  const ServesProviderOrder({
    super.key,
    this.order,
    this.isFirst,
    this.isLast,
    this.withOffer,
  });
  final bool? isFirst;
  final bool? isLast;
  final OrderTicnical? order;
  final bool? withOffer;
  @override
  Widget build(BuildContext context) {
    var margin = EdgeInsets.only(right: 10);
    if (isFirst == true) {
      margin = EdgeInsets.only(right: 20);
    }
    if (isLast == true) {
      margin = EdgeInsets.only(right: 10, left: 20);
    }
    var cat =
        BlocProvider.of<CategoriesCubit>(context).categoryList
            .firstWhereOrNull((element) => element.id == order?.category.id)
            ?.translations
            .firstOrNull
            ?.name ??
        "";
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
                  cat,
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
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width - 60,
              child: Text(
                order?.details ?? "",
                overflow: TextOverflow.fade,
                style: FontManager.s8w400,
              ),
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
                "${order?.orderImages.length ?? ""} ${TextManager.attachedFiles}",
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
              Text(order?.address ?? "", style: FontManager.s8w400),
            ],
          ),
          SizedBox(height: 3),
          Text(order?.client.name ?? "", style: FontManager.s12w700()),
          SizedBox(height: 5),
          SizedBox(
            width: 142,
            height: 27,
            child: ElevatedButton(
              onPressed:
                  () => getTo(
                    OfferDitalsScreen(
                      withOffer: withOffer ?? false,
                      id: order?.id ?? -1,
                      isServerProveder: true,
                    ),
                  ),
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
