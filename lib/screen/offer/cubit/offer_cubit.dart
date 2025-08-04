import 'dart:io';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart';
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:osta_app/data/model/report_model/report_model.dart';
import 'package:osta_app/data/models/order/add_order.dart';
import 'package:osta_app/data/models/order/cubit/order_cubit.dart';
import 'package:osta_app/data/models/order/order_controller.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/widget/dialog.dart';
import 'package:osta_app/screen/offer/offer_ditals_screen.dart';
import 'package:osta_app/screen/offer/widget/option_filter.dart';
import 'package:osta_app/screen/offer/widget/rate_start_widget.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../data/hostting/api.dart';
import '../../../data/models/order/order.dart';
part 'offer_state.dart';


class OfferCubit extends Cubit<OfferState> {
  int rating = 0;
  int? orderId;
  void changeRating(int value) {
    rating = value;
    emit(RatingChangedState());
  }

  OfferCubit() : super(OfferInitial());
  int? filterOption;
  AddOrder? order;
  List<XFile>? listImage;
  TextEditingController reviewController = TextEditingController();
  // LatLng? location;
  void showImageWithFile(BuildContext context, int i) async {
    Get.dialog(
      AlertDialog(
        contentPadding: EdgeInsets.zero,
        content: Stack(
          children: [
            SizedBox(
              width: MediaQuery.sizeOf(context).width - 60,
              child: Image.file(File(listImage?[i].path ?? "")),
            ),
            Positioned(
              top: 10,
              left: 20,
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: ColorManager.white,
                    ),
                    child: IconButton(
                      onPressed: () {
                        Get.back();
                        order!.images.remove(order!.images[i]);
                        emit(AddImage());
                      },
                      icon: Icon(Icons.delete, color: ColorManager.red),
                    ),
                  ),
                  SizedBox(width: 10),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: ColorManager.white,
                    ),
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.check, color: ColorManager.primary),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showImageNetwork(BuildContext context, String url) async {
    Get.dialog(
      AlertDialog(
        contentPadding: EdgeInsets.zero,
        content: Stack(
          children: [
            SizedBox(
              width: MediaQuery.sizeOf(context).width - 60,
              child: Image.network(
                url,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
              ),
            ),
            Positioned(
              top: 10,
              left: 20,
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: ColorManager.white,
                    ),
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.check, color: ColorManager.primary),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // void addOrder({
  //   required BuildContext context,
  //   required bool withTicnical,
  //   required String detsils,
  //   required LatLng location,
  //   required String textLocation,
  //   int? technicianID,
  // }) async {
  //   progressDialog();
  //   if (withTicnical) {
  //     OrderModelWithTechnician order = OrderModelWithTechnician(
  //       area:
  //           BlocProvider.of<ServiceProviderCubit>(
  //             context,
  //           ).serviseProviderModel.areaId,
  //       categoryId:
  //           BlocProvider.of<ServiceProviderCubit>(
  //             context,
  //           ).serviseProviderModel.categoryId,
  //       city:
  //           BlocProvider.of<ServiceProviderCubit>(
  //             context,
  //           ).serviseProviderModel.governorateId,
  //       details: detsils,
  //       images: listImage,
  //       subcategories:
  //           BlocProvider.of<ServiceProviderCubit>(
  //             context,
  //           ).serviseProviderModel.subcategories,
  //       lat: location.latitude,
  //       log: location.longitude,
  //       technicianID: technicianID,
  //       address: textLocation,
  //     );
  //     await OrderController().addOrderWithTechnician(order);
  //   } else {
  //     OrderModelWithOutTechnician order = OrderModelWithOutTechnician(
  //       area:
  //           BlocProvider.of<ServiceProviderCubit>(
  //             context,
  //           ).serviseProviderModel.areaId,
  //       categoryId:
  //           BlocProvider.of<ServiceProviderCubit>(
  //             context,
  //           ).serviseProviderModel.categoryId,
  //       city:
  //           BlocProvider.of<ServiceProviderCubit>(
  //             context,
  //           ).serviseProviderModel.governorateId,
  //       details: detsils,
  //       images: listImage,
  //       subcategories:
  //           BlocProvider.of<ServiceProviderCubit>(
  //             context,
  //           ).serviseProviderModel.subcategories,
  //       lat: location.latitude,
  //       log: location.longitude,
  //       address: textLocation,
  //     );
  //     await OrderController().addOrderWithOutTechnician(order);
  //   }
  //   Get.back();
  // }

  void offerFilter() {
    dialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            TextManager.sortBy,
            style: FontManager.s14w700(color: ColorManager.primary),
          ),
          IconButton(onPressed: () => Get.back(), icon: Icon(Icons.close)),
        ],
      ),
      content: OptionFilter(),
    );
  }

  void rateServies() {
    final box = GetStorage();
    final savedTechnicianName = box.read('technician_name') ?? "هذا الفنى ";
    Get.dialog(
      Center(
        child: AlertDialog(
          contentPadding: EdgeInsets.all(0),
          backgroundColor: Colors.transparent,
          content: Center(
            child: Container(
              padding: EdgeInsets.all(0),
              height: Get.height,
              width: Get.width,
              color: Colors.transparent,
              child: Stack(
                children: [
                  Positioned(
                    top: 40,
                    child: Container(
                      width: Get.width - 80,
                      padding: EdgeInsets.only(
                        bottom: 20,
                        left: 20,
                        right: 20,
                        top: 50,
                      ),
                      margin: EdgeInsets.all(0),
                      decoration: BoxDecoration(
                        color: ColorManager.white,
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Column(
                        children: [
                          // Text(
                          //   'كيف كانت الخدمة مع ${order?.technician?.name ?? ""}',
                          //   style: FontManager.s16w700(),
                          // ),
                          // SizedBox(height: 10),
                          Text(
                            TextManager.rateTheService,
                            style: FontManager.s12w400(
                              color: ColorManager.textHint2,
                            ),
                          ),

                          //RateStartWidget(),
                          RateStartWidget(
                            onRatingChanged: (val) {
                              changeRating(val);
                            },
                            technicianName: savedTechnicianName ,
                          ),


                          SizedBox(height: 20),
                          Container(
                            decoration: BoxDecoration(
                              color: ColorManager.lightGrey,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            width: Get.width - 20,
                            height: 175,
                            child: TextFormField(
                              controller: reviewController,
                              maxLines: 7,
                              minLines: 7,
                              style: FontManager.s15w400(),
                              decoration: InputDecoration(
                                hintStyle: FontManager.s15w400(
                                  color: ColorManager.textHint2,
                                ),
                                hintText: TextManager.describeYourExperience,
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          SizedBox(
                            width: Get.width - 20,
                            height: 34,
                            child: ElevatedButton(
                              onPressed: () async {
                                if (rating == 0 ) {
                                  Get.snackbar("تنبيه", "الرجاء إدخال التقييم ");
                                  return;
                                }
                                print("🚀 Sending review: order_id=$orderId, rating=$rating, review=${reviewController.text}");
                                try {
                                  final response = await Api.dioWithToken.post(
                                    Api.rateOrder,
                                    data: {
                                      "order_id": orderId,
                                      "rating": rating,
                                      "review": reviewController.text.trim(),
                                    },
                                  );

                                  if (response.statusCode == 200) {
                                    Get.back();
                                    Get.snackbar("نجاح", "تم إرسال التقييم بنجاح");
                                    rating = 0;
                                    reviewController.clear();
                                  } else {
                                    Get.snackbar("خطأ", "حدث خطأ أثناء إرسال التقييم");
                                  }
                                } catch (e) {
                                  if (e is DioException && e.response != null && e.response?.data["message"] != null) {
                                    String message = e.response?.data["message"];
                                    Get.snackbar("خطأ", message);
                                  } else {
                                    Get.snackbar("خطأ", "فشل الاتصال بالسيرفر");
                                  }

                                  print("❌ Error sending rating: $e");
                                }
                              },
                              child: Text(
                                TextManager.sendEvaluation,
                                style: FontManager.s12w700(
                                  color: ColorManager.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 0.5,
                              color: ColorManager.lightGrey,
                              offset: Offset(4, 4),
                              blurStyle: BlurStyle.inner,
                            ),
                            BoxShadow(
                              blurRadius: 0.5,
                              color: ColorManager.lightGrey,
                              offset: Offset(-4, -4),
                              blurStyle: BlurStyle.inner,
                            ),
                          ],
                          borderRadius: BorderRadius.circular(50),
                          color: ColorManager.white,
                        ),
                        child: Center(
                          child: Container(
                            height: 68,
                            width: 68,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: ColorManager.lightGrey,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.star,
                                color: ColorManager.gold,
                                size: 50,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    height: 130,
                    right: 10,
                    child: SizedBox(
                      height: 20,
                      child: IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(Icons.close),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void changeFilter(int? value) {
    filterOption = value;
    emit(OfferChangeFilter());
  }

  void doneFilter() {
    Get.back();
    emit(OfferChangeFilter());
  }

  void viewDetails({
    required int id,
    required bool withOrder,
    bool? isServerProveder,
  }) => getTo(
    OfferDitalsScreen(
      withOffer: withOrder,
      isServerProveder: isServerProveder,
      id: id,
    ),
  );

  Future<bool> addOrder(
    BuildContext context,
    String adress,
    String details,
    LatLng location, {
    int? tId,
  }) async {
    List<int> subIds = [];
    for (var element
        in BlocProvider.of<ServiceProviderCubit>(
          context,
        ).activeListSubCategory) {
      subIds.add(element.id);
    }
    BlocProvider.of<OfferCubit>(context).order = AddOrder(
      address: adress,
      areaId: BlocProvider.of<HomeCubit>(context).areaId ?? -1,
      categoryId:
          BlocProvider.of<ServiceProviderCubit>(
            context,
          ).activeListCategory.first.id,
      details: details,
      governorateId: BlocProvider.of<HomeCubit>(context).regionId ?? -1,
      images: BlocProvider.of<OfferCubit>(context).listImage ?? [],
      lat: location.latitude,
      long: location.longitude,
      subcategories: subIds,
      technicianId: tId,
    );
    progressDialog();
    var check = await OrderController().addOrder(order!);
    Get.back();
    if (check) {
      Get.back();
      Get.snackbar(
        'ملاحظة',
        'تمت اضافة الطلب بنجاح',
        // backgroundColor: ColorManager.primary,
        // colorText: ColorManager.white,
      );
      return true;
    }
    return false;
  }

  Future<void> sendReport(int id) async {
    // ignore: unused_local_variable
    String? choise;
    TextEditingController notes = TextEditingController();
    List<DropdownMenuItem<String>> list = [];
    List<String> user = [
      'تأخير الفني عن الموعد',
      'عدم الحضور إطلاقًا',
      'سوء في أداء العمل',
      'زيادة غير مبررة في السعر',
      'سوء التعامل أو الكلام',
      'عدم إحضار المعدات اللازمة',
      'إلغاء فجائي للخدمة',
      'شيئ أخر',
    ];
    List<String> tecnical = [
      'عدم التزام العميل بالموعد',
      'العنوان غير دقيق أو صعب الوصول',
      'سلوك غير لائق من العميل',
      'الطلب غير مطابق للوصف',
      'إلغاء فجائي من العميل',
      'عدم دفع المبلغ المطلوب',
      'طلب أعمال إضافية خارج الطلب',
      'بيئة العمل غير آمنة أو غير مريحة',
      'شيئ أخر',
    ];
    var storage = GetStorage();
    var type = storage.read('type');

    for (var element in type == 'clinet' ? user : tecnical) {
      list.add(
        DropdownMenuItem(
          value: element,
          child: Text(
            element,
            style: FontManager.s10w700(color: ColorManager.black),
          ),
        ),
      );
    }

    Get.dialog(
      AlertDialog(
        title: Center(
          child: Text(
            'الرجاء توصيف المشكلة',
            style: FontManager.s12w700(color: ColorManager.black),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              hint: Text(
                'حدد نوع الشكوى',
                style: FontManager.s10w700(color: ColorManager.textHint2),
              ),
              borderRadius: BorderRadius.circular(10),
              items: list,
              onChanged: (value) => choise = value,
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: TextFormField(
                decoration: InputDecoration(hintText: 'توصيف المشكلة'),
                controller: notes,
                maxLines: 4,
                minLines: 4,
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 30,
              child: ElevatedButton(
                onPressed: () async {
                  var report = ReportModel(
                    description: notes.text,
                    orderId: id,
                    title: choise ?? "",
                  );
                  await ReportController().reportService(report);
                },
                child: Text(
                  'ارسال',
                  style: FontManager.s12w700(color: ColorManager.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> addImageToOrder() async {
    var image = ImagePicker();
    listImage = await image.pickMultiImage(limit: 3);
    emit(AddImage());
  }

  void clearImages() {
    listImage?.clear();
    emit(OfferInitial());
  }


  Future<bool> requestAccept(int? id, bool accepted) async {
    return await OrderCubit().acceptOrder(id!, accepted);
  }

  Future<bool> sendOffer(int? id) async {
    return await OrderCubit().sendOffer(id!);
  }



  Future<void> deleteOrder(BuildContext context, int orderId) async {
    try {
      final response = await Api.dioWithToken.get(
        Api.deleteOrder,
        queryParameters: {"order_id": orderId},
      );

      if (response.statusCode == 200) {
        Get.snackbar(
          'ملاحظة',
          'تم حذف الطلب بنجاح',
          // backgroundColor: ColorManager.primary,
          // colorText: ColorManager.white,
          snackPosition: SnackPosition.TOP,
        );
        BlocProvider.of<OrderCubit>(context).deleteOrderLocally(orderId);
        // var type = GetStorage().read('type');
        // await BlocProvider.of<OrderCubit>(context).getOrder(context, type);

      } else {
        // Get.snackbar(
        //   'خطأ',
        //   'فشل في حذف الطلب',
        //   backgroundColor: Colors.red,
        //   colorText: Colors.white,
        //   snackPosition: SnackPosition.TOP,
        // );
        print('❌ فشل في حذف الطلب - كود الاستجابة: ${response.statusCode}');
      }
    } catch (e) {
      // Get.snackbar(
      //   'خطأ',
      //   'حدث خطأ أثناء الحذف',
      //   backgroundColor: Colors.red,
      //   colorText: Colors.white,
      //   snackPosition: SnackPosition.TOP,
      // );
      print('❌ حدث خطأ أثناء الحذف: $e');
    }
  }


}
