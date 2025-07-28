import 'package:flutter_svg/svg.dart';
import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/models/order/order.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/offer/cubit/offer_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/order/cubit/order_cubit.dart';
import 'StatusDropdown.dart';

class OrderWidget extends StatefulWidget {
  const OrderWidget({
    super.key,
    required this.order,
    required this.isServiesProvider,
  });
  final Order? order;
  final bool? isServiesProvider;

  @override
  State<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends State<OrderWidget> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    if (widget.order == null) {
      return Container(
        height: 150,
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: ColorManager.white,
          borderRadius: BorderRadius.circular(10),
        ),
      );
    }


    String _getShortDetails(String details) {
      List<String> words = details.split(" ");
      if (words.length <= 5) return details;
      return words.sublist(0, 5).join(" ") + " ...";
    }


    bool shouldShowChatButton(Order order, bool isServiceProvider) {
      if (isServiceProvider) {
        // الفني بيتكلم مع العميل
        return order.clientId != null;
      } else {
        // العميل بيتكلم مع الفني
        return order.technician != null;
      }
    }



    ChatUserInfo buildChatInfo(Order order, bool isServiceProvider) {
      if (isServiceProvider) {
        // الفني بيتكلم مع العميل
        return ChatUserInfo(
         // userId: (order.clientId ?? 1) - 1,
          userId: order.clientId ?? -1,
          name: "العميل",
          image: "",
          technicianId: order.technician?.id ?? -1,
        );
      } else {
        // العميل بيتكلم مع الفني
        return ChatUserInfo(
          userId: order.technician?.userId ?? -1,
          name: order.technician?.user?.name ?? "الفني",
          image: order.technician?.profileImage ?? "",
          technicianId: order.technician?.id ?? -1,
        );
      }
    }

    final chatInfo = buildChatInfo(widget.order!, widget.isServiesProvider ?? false);

    debugPrint("=== DEBUG ORDER INFO ===");
    debugPrint("Technician ID: ${widget.order?.technician?.userId}");
    debugPrint("Technician User ID: ${widget.order?.technician?.id}");
    debugPrint("Technician User: ${widget.order?.technician?.user}");
    debugPrint("client Name: ${widget.order?.clientId}");
    debugPrint("Technician Profile Image: ${widget.order?.technician?.profileImage}");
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
          //if (order.status == 'pending')
          if (!(widget.isServiesProvider ?? false) && widget.order!.status == 'pending')
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Text(widget.order?.details ?? "",style: TextStyle(fontSize: 13),),
                Text(
                  _getShortDetails(widget.order?.details ?? ""),
                  style: TextStyle(fontSize: 13),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 18.0),
                    child: IconButton(
                     // icon: Icon(Icons.delete, color: Colors.red),
                      icon: SvgPicture.asset(
                      'lib/data/images/delete_svgrepo.com.svg',
                      height: 30,
                      width: 30,
                    ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text('تأكيد الحذف'),
                            content: Text('هل أنت متأكد من حذف هذا الطلب؟'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text(
                                  'إلغاء',
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: ColorManager.primary,
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                  BlocProvider.of<OfferCubit>(context).deleteOrder(context, widget.order!.id);
                                  context.read<OrderCubit>().deleteOrderLocally(widget.order!.id);
                                },
                                child: Text(
                                  'حذف',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),


          // widget.isServiesProvider ?? false
          //     ? RowOfferServiesCategory(
          //       catygory: widget.order?.categoryName ?? "",
          //       subCategory: widget.order?.subCategoryName ?? "",
          //       ditals: widget.order?.details ?? "",
          //     )
          //     : RowOfferCategory(
          //       catygory: widget.order?.categoryName ?? "",
          //       subCategory: widget.order?.subCategoryName ?? "",
          //       state: widget.order?.status ?? "",
          //       ditals: widget.order?.details ?? "",
          //     ),
          widget.isServiesProvider ?? false
              ? Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // StatusDropdown(
              //   items: ["بانتظار الخدمة", "تمت الخدمة"],
              //   initialValue: "بانتظار الخدمة",
              //   onChanged: (value) {
              //     print("تم اختيار: $value");
              //
              //   },
              // ),
              // StatusDropdown(
              //   items: ["بانتظار الخدمة", "تمت الخدمة"],
              //   initialValue: widget.order?.status == "completed" ? "تمت الخدمة" : "بانتظار الخدمة",
              //   orderId: widget.order?.id ?? -1,
              // ),
              StatusDropdown(
                orderId: widget.order!.id,
                initialValue: widget.order!.status,
                //items: [],
                allStatuses: ['pending', 'completed','confirmed'],
              ),


              SizedBox(height: 10),
              RowOfferServiesCategory(
                catygory: widget.order?.categoryName ?? "",
                subCategory: widget.order?.subCategoryName ?? "",
                ditals: widget.order?.details ?? "",
              ),
            ],
          )
              : RowOfferCategory(
            catygory: widget.order?.categoryName ?? "",
            subCategory: widget.order?.subCategoryName ?? "",
            state: widget.order?.status ?? "",
            ditals: widget.order?.details ?? "",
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
                "${widget.order?.orderImages.length ?? ""} ${TextManager.attachedFiles}",
                style: FontManager.s8w400wC(color: ColorManager.primary),
              ),
            ],
          ),
          SizedBox(height: 5),
          Text(
            widget.order?.address ?? "",
            style: FontManager.s10w400(color: ColorManager.textHint2),
          ),
          SizedBox(height: 5),
          // Text(
          //   order?.technicianId == null
          //       ? (order?.offers.length.toString() ?? "")
          //       : (order?.technicianName ?? ""),
          //   style: FontManager.s12w700(),
          // ),
          // Text(
          //   order?.technicianId != null
          //       ? (order?.technicianName ?? "")
          //       : ((order?.offers.isEmpty ?? true)
          //       ? "لا يوجد عروض حتى الآن"
          //       : "لديك عروض الآن (${order?.offers.length} عروض)"),
          //   style: FontManager.s12w700(),
          // ),
          widget.order?.technicianId != null
              ? Text(
            widget.order?.technicianName ?? "",
            style: FontManager.s12w700(),
          )
              : ((widget.order?.offers.isEmpty ?? true)
              ? Text(
            "لا يوجد عروض حتى الآن",
            style: FontManager.s12w700(),
          )
              : Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "لديك عروض الآن ",
                  style: FontManager.s12w700(),
                ),
                TextSpan(
                  text: "( ${widget.order?.offers.length} عروض )",
                  style: FontManager.s12w700(
                    color: ColorManager.darkPrimary,
                  ),
                ),
              ],
            ),
          )),
          SizedBox(height: 10),
          SizedBox(
            height: 27,
            child: Row(
              mainAxisAlignment:
                  widget.order?.technicianId == null
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed:
                      () => BlocProvider.of<OfferCubit>(context).viewDetails(
                        withOrder: widget.order?.technicianId == null,
                        isServerProveder: widget.isServiesProvider,
                        id: widget.order?.id ?? -1,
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
                 visible: shouldShowChatButton(widget.order!, widget.isServiesProvider ?? false),
                 child: ElevatedButton(
                    onPressed: () {
                      BlocProvider.of<ServiceProviderCubit>(context).chatWithServiceProveder(
                        chatInfo.userId,
                        chatInfo.name,
                        chatInfo.image,
                        true,
                        chatInfo.technicianId,
                      );
                    },

                    style: ButtonStyle(
                      elevation: WidgetStatePropertyAll(0),
                      backgroundColor: WidgetStatePropertyAll(ColorManager.lightPrimary2),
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
                )

              ],
            ),
          ),

          Visibility(
            visible: widget.order?.status == "completed" && !(widget.isServiesProvider ?? false),
            child: Column(
              children: [
                SizedBox(height: 5),
                Row(
                  children: [
                    SizedBox(
                      height: 27,
                      width: MediaQuery.sizeOf(context).width - 70,
                      child: ElevatedButton(
                        onPressed: () {
                          final technicianName = widget.order?.technicianName ?? "الفني";
                          final box = GetStorage();
                          box.write('technician_name', technicianName);
                          BlocProvider.of<OfferCubit>(context).orderId = widget.order?.id;
                          BlocProvider.of<OfferCubit>(context).rateServies();
                        },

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
                margin: EdgeInsets.only(right: 1,left: 5),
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
              margin: EdgeInsets.only(right: 5,left: 1),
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
