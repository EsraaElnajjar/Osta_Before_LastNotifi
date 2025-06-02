import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderWidget extends StatelessWidget {
  const OrderWidget({
    super.key,
    required this.catygory,
    required this.subCategory,
    required this.ditals,
    required this.location,
    required this.media,
    required this.nameOrNumOrder,
    required this.offer,
    required this.state,
    this.isServiesProvider,
    required this.id,
  });
  final String catygory;
  final String subCategory;
  final String state;
  final String ditals;
  final int media;
  final String location;
  final String nameOrNumOrder;
  final bool offer;
  final bool? isServiesProvider;
  final int id;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 20, right: 20, top: 10),
      padding: EdgeInsets.all(15),
      width: MediaQuery.sizeOf(context).width - 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: ColorManager.lightGrey,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          isServiesProvider ?? false
              ? RowOfferServiesCategory(
                catygory: catygory,
                subCategory: subCategory,
                ditals: ditals,
              )
              : RowOfferCategory(
                catygory: catygory,
                subCategory: subCategory,
                state: state,
                ditals: ditals,
              ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(
                Icons.attachment_outlined,
                color: ColorManager.primary,
                size: 10,
              ),
              Text(
                "$media ${TextManager.attachedFiles}",
                style: FontManager.s8w400wC(color: ColorManager.primary),
              ),
            ],
          ),
          SizedBox(height: 5),
          Text(
            location,
            style: FontManager.s10w400(color: ColorManager.textHint2),
          ),
          SizedBox(height: 5),
          Text(nameOrNumOrder, style: FontManager.s12w700()),
          SizedBox(height: 10),
          SizedBox(
            height: 27,
            child: Row(
              mainAxisAlignment:
                  offer
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed:
                      () => BlocProvider.of<OfferCubit>(context).viewDetails(
                        withOrder: offer,
                        isServerProveder: isServiesProvider,
                        id: id,
                      ),
                  style: ButtonStyle(
                    padding: WidgetStatePropertyAll(EdgeInsets.all(0)),
                    fixedSize: WidgetStatePropertyAll(
                      Size(MediaQuery.sizeOf(context).width / 2 - 40, 27),
                    ),
                  ),
                  child: Text(
                    TextManager.viewDetails,
                    style: FontManager.s10w700(color: ColorManager.white),
                  ),
                ),
                Visibility(
                  visible: !offer,
                  child: ElevatedButton(
                    onPressed:
                        () => BlocProvider.of<ServiceProviderCubit>(
                          context,
                        ).chatWithServiceProveder(1, "alaa", ""),
                    style: ButtonStyle(
                      elevation: WidgetStatePropertyAll(0),
                      backgroundColor: WidgetStatePropertyAll(
                        ColorManager.lightPrimary2,
                      ),
                      padding: WidgetStatePropertyAll(EdgeInsets.all(0)),
                      fixedSize: WidgetStatePropertyAll(
                        Size(MediaQuery.sizeOf(context).width / 2 - 40, 27),
                      ),
                    ),
                    child: Text(
                      TextManager.chats,
                      style: FontManager.s10w700(color: ColorManager.primary),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Visibility(
            visible: state == "completed",
            child: Column(
              children: [
                SizedBox(height: 5),
                Row(
                  children: [
                    SizedBox(
                      height: 27,
                      width: MediaQuery.sizeOf(context).width - 70,
                      child: ElevatedButton(
                        onPressed:
                            () =>
                                BlocProvider.of<OfferCubit>(
                                  context,
                                ).rateServies(),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.star,
                                  color: ColorManager.gold,
                                  size: 10,
                                ),
                                Icon(
                                  Icons.star,
                                  color: ColorManager.gold,
                                  size: 10,
                                ),
                                Icon(
                                  Icons.star,
                                  color: ColorManager.gold,
                                  size: 10,
                                ),
                                Icon(
                                  Icons.star,
                                  color: ColorManager.gold,
                                  size: 10,
                                ),
                                Icon(
                                  Icons.star,
                                  color: ColorManager.gold,
                                  size: 10,
                                ),
                              ],
                            ),
                            Text(
                              TextManager.rateTheService,
                              style: FontManager.s10w700(
                                color: ColorManager.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RowOfferCategory extends StatelessWidget {
  const RowOfferCategory({
    super.key,
    required this.catygory,
    required this.subCategory,
    required this.state,
    required this.ditals,
    this.color,
  });

  final String catygory;
  final String subCategory;
  final String state;
  final String ditals;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    Color? background;
    Color? iconColor;
    String? textstate;
    Color? textColor;
    IconData? icon;
    switch (state) {
      case "completed":
        {
          background = ColorManager.primary;
          iconColor = textColor = ColorManager.white;
          textstate = TextManager.serviceDone;
          icon = Icons.done_all;
        }
      case "canceled":
        {
          background = ColorManager.red;
          iconColor = textColor = ColorManager.white;
          textstate = TextManager.serviceCansell;
          icon = Icons.cancel;
        }
      case "confirmed":
        {
          background = ColorManager.blue;
          iconColor = textColor = ColorManager.white;
          textstate = TextManager.serviceConformed;
          icon = Icons.check;
        }
      default:
        {
          background = ColorManager.gold;
          iconColor = textColor = ColorManager.black;
          textstate = TextManager.waitingForService;
          icon = Icons.hourglass_top_outlined;
        }
    }
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 1,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 5),
                height: 22,
                // width: (MediaQuery.sizeOf(context).width - 55) / 3,
                decoration: BoxDecoration(
                  color: ColorManager.lightPrimary4,
                  borderRadius: BorderRadius.circular(3),
                ),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                child: Center(
                  child: Text(
                    catygory,
                    overflow: TextOverflow.fade,
                    style: FontManager.s12w400(color: ColorManager.primary),
                  ),
                ),
              ),
            ),
            Visibility(
              replacement: Expanded(flex: 1, child: SizedBox()),
              visible: subCategory.isNotEmpty,
              child: Expanded(
                flex: 1,
                child: Container(
                  height: 22,
                  //  width: (MediaQuery.sizeOf(context).width - 55) / 3,
                  decoration: BoxDecoration(
                    color: ColorManager.lightPrimary4,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Center(
                    child: Text(
                      subCategory,
                      overflow: TextOverflow.fade,
                      style: FontManager.s12w400(color: ColorManager.primary),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 5),
              height: 22,
              width: 100,
              // width: (MediaQuery.sizeOf(context).width - 55) / 3,
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(icon, color: iconColor, size: 12),
                    Text(
                      textstate,
                      overflow: TextOverflow.fade,
                      style: FontManager.s11w400(color: textColor),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Container(
          margin: EdgeInsets.symmetric(vertical: 5),
          padding: EdgeInsets.all(3),
          height: 40,
          width: (MediaQuery.sizeOf(context).width - 40),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: color ?? ColorManager.white,
          ),
          child: Text(
            ditals,
            style: FontManager.s10w400(),
            overflow: TextOverflow.fade,
          ),
        ),
      ],
    );
  }
}

class RowOfferServiesCategory extends StatelessWidget {
  const RowOfferServiesCategory({
    super.key,
    required this.catygory,
    required this.subCategory,
    required this.ditals,
  });

  final String catygory;
  final String subCategory;
  final String ditals;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          runSpacing: 5,
          spacing: 5,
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
                  SizedBox(
                    //  width: (MediaQuery.sizeOf(context).width - 50) / 3,
                    child: Text(
                      catygory,
                      overflow: TextOverflow.fade,
                      style: FontManager.s12w400(color: ColorManager.primary),
                    ),
                  ),
                  SizedBox(width: 5),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: ColorManager.lightPrimary4,
                borderRadius: BorderRadius.circular(3),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    //  width: (MediaQuery.sizeOf(context).width - 50) / 3,
                    child: Text(
                      subCategory,
                      overflow: TextOverflow.fade,
                      style: FontManager.s12w400(color: ColorManager.primary),
                    ),
                  ),
                  SizedBox(width: 5),
                ],
              ),
            ),
          ],
        ),
        Container(
          margin: EdgeInsets.symmetric(vertical: 5),
          padding: EdgeInsets.all(3),
          height: 40,
          width: MediaQuery.sizeOf(context).width - 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: ColorManager.white,
          ),
          child: SizedBox(
            width: (MediaQuery.sizeOf(context).width - 50) / 3,
            child: Text(
              ditals,
              style: FontManager.s10w400(),
              overflow: TextOverflow.clip,
            ),
          ),
        ),
      ],
    );
  }
}
