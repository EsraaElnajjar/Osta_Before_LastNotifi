// import 'package:dio/dio.dart' as dio;
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:osta_app/data/hostting/api.dart';
// import 'package:osta_app/data/models/categories/categories.dart';
// import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';
// import 'package:osta_app/data/setting/color_manager.dart';
// import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
// import 'package:osta_app/screen/Auth/login_screen.dart';
// import 'package:osta_app/screen/offer/offer_claint_screen.dart';
// import 'package:osta_app/screen/widget/transition_page.dart';

// class OrderController {
//   Future<bool> addOrderWithOutTechnician(
//     OrderModelWithOutTechnician orderModel,
//   ) async {
//     var responce = await Api.dioWithToken
//         .post(
//           Api.addOrderWithOuTtechnician,
//           data: await orderModel.toFormData(),
//         )
//         .catchError((error) {
//           return dio.Response(
//             requestOptions: dio.RequestOptions(path: Api.register),
//             statusCode: 500,
//             statusMessage: error.response.data['error'],
//           );
//         });
//     if (responce.statusCode == 201) {
//       Get.back();
//       Get.snackbar(
//         'ملاحظة',
//         'تمت اضافة الطلب بنجاح',
//         backgroundColor: ColorManager.primary,
//         colorText: ColorManager.white,
//       );
//       return true;
//     } else {
//       Get.snackbar(
//         'خطأ',
//         'هناك خطأ ما الرجاء الاتصال بالمسؤول',
//         backgroundColor: ColorManager.red,
//         colorText: ColorManager.white,
//       );
//       return false;
//     }
//   }

//   Future<bool> addOrderWithTechnician(
//     OrderModelWithTechnician orderModel,
//   ) async {
//     var responce = await Api.dioWithToken
//         .post(Api.addOrderWithTtechnician, data: await orderModel.toFormData())
//         .catchError((error) {
//           return dio.Response(
//             requestOptions: dio.RequestOptions(path: Api.register),
//             statusCode: 500,
//             statusMessage: error.response.data['error'],
//           );
//         });
//     if (responce.statusCode == 201) {
//       Get.back();
//       Get.snackbar(
//         'ملاحظة',
//         'تمت اضافة الطلب بنجاح',
//         backgroundColor: ColorManager.primary,
//         colorText: ColorManager.white,
//       );
//       return true;
//     } else {
//       Get.snackbar(
//         'خطأ',
//         'هناك خطأ ما الرجاء الاتصال بالمسؤول',
//         backgroundColor: ColorManager.red,
//         colorText: ColorManager.white,
//       );
//       return false;
//     }
//   }

//   Future<OrderResponse?> getMyOrder(BuildContext context) async {
//     if (!(await AuthCubit().checkToken())) {
//       getOffAll(LoginScreen(screen: OfferClaintScreen()));
//       return null;
//     }
//     var response = await Api.dioWithToken.get(Api.clientOrder).catchError((
//       error,
//     ) {
//       Get.back();
//       return dio.Response(
//         requestOptions: dio.RequestOptions(path: Api.clientOrder),
//         statusCode: 500,
//         statusMessage: error.response.data['error'],
//       );
//     });
//     if (response.statusCode == 200) {
//       if (context.mounted) {
//         var cat =
//             await BlocProvider.of<CategoriesCubit>(context).getcategoryList();
//         return OrderResponse.fromJson(response.data, cat);
//       } else {
//         Get.snackbar(
//           'خطأ',
//           'erorr context',
//           backgroundColor: ColorManager.red,
//           colorText: ColorManager.white,
//         );
//       }
//     } else {
//       Get.snackbar(
//         'خطأ',
//         'هناك خطأ ما الرجاء الاتصال بالمسؤول',
//         backgroundColor: ColorManager.red,
//         colorText: ColorManager.white,
//       );
//     }
//     return null;
//   }
// }

// class OrderModelWithOutTechnician {
//   late int? categoryId;
//   late int? city;
//   late int? area;
//   late String? details;
//   late List<int>? subcategories;
//   late List<XFile>? images;
//   late double? lat;
//   late double? log;
//   late String? address;

//   OrderModelWithOutTechnician({
//     this.area,
//     this.categoryId,
//     this.city,
//     this.details,
//     this.images,
//     this.subcategories,
//     this.lat,
//     this.log,
//     this.address,
//   });

//   Future<dio.FormData> toFormData() async {
//     List<dio.MultipartFile> listImage = [];
//     for (XFile element in images ?? []) {
//       listImage.add(
//         await dio.MultipartFile.fromFile(element.path, filename: element.name),
//       );
//     }
//     var data = dio.FormData.fromMap({
//       'category_id': categoryId,
//       'governorate_id': city,
//       'area_id': area,
//       'details': details,
//       'lat': lat,
//       'long': log,
//       'address': address,
//     });
//     for (var i = 0; i < subcategories!.length; i++) {
//       data.fields.add(
//         MapEntry('subcategories[$i]', subcategories![i].toString()),
//       );
//     }

//     for (var i = 0; i < listImage.length; i++) {
//       data.files.add(MapEntry('images[$i]', listImage[i]));
//     }
//     return data;
//   }
// }

// class OrderModelWithTechnician {
//   late int? categoryId;
//   late int? technicianID;
//   late int? city;
//   late int? area;
//   late String? details;
//   late List<int>? subcategories;
//   late List<XFile>? images;
//   late double? lat;
//   late double? log;
//   late String? address;

//   OrderModelWithTechnician({
//     this.area,
//     this.categoryId,
//     this.city,
//     this.details,
//     this.images,
//     this.subcategories,
//     this.technicianID,
//     this.lat,
//     this.log,
//     this.address,
//   });

//   Future<dio.FormData> toFormData() async {
//     List<dio.MultipartFile> listImage = [];
//     for (XFile element in images ?? []) {
//       listImage.add(
//         await dio.MultipartFile.fromFile(element.path, filename: element.name),
//       );
//     }
//     var data = dio.FormData.fromMap({
//       'category_id': categoryId,
//       'governorate_id': city,
//       'area_id': area,
//       'details': details,
//       'technician_id': technicianID,
//       'lat': lat,
//       'long': log,
//       'address': address,
//     });
//     for (var i = 0; i < subcategories!.length; i++) {
//       data.fields.add(
//         MapEntry('subcategories[$i]', subcategories![i].toString()),
//       );
//     }
//     for (var i = 0; i < images!.length; i++) {
//       data.files.add(MapEntry('images[$i]', listImage[i]));
//     }
//     return data;
//   }
// }

// class OrderResponse {
//   late bool status;
//   late List<OrderData> data;

//   OrderResponse({required this.status, required this.data});

//   factory OrderResponse.fromJson(
//     Map<String, dynamic> json,
//     List<Category> categories,
//   ) {
//     List<OrderData> list = [];
//     for (var element in json['data']) {
//       list.add(OrderData.fromJson(element, categories));
//     }
//     return OrderResponse(status: json['status'], data: list);
//   }
// }

// class OrderData {
//   late int id;
//   late int clientId;
//   late int? technicianId;
//   late int categoryId;
//   late int governorateId;
//   late int areaId;
//   late double long;
//   late double lat;
//   late String details;
//   late String status;
//   late DateTime createdAt;
//   late DateTime updatedAt;
//   late List<String> orderSubservices;
//   late List<OrderImage> images;
//   late List<OrderOffer> offers;
//   late String categoryName;
//   late String address;

//   OrderData({
//     required this.areaId,
//     required this.categoryId,
//     required this.clientId,
//     required this.createdAt,
//     required this.details,
//     required this.governorateId,
//     required this.id,
//     required this.lat,
//     required this.long,
//     required this.status,
//     required this.updatedAt,
//     required this.orderSubservices,
//     required this.technicianId,
//     required this.images,
//     required this.offers,
//     required this.categoryName,
//     required this.address,
//   });

//   factory OrderData.fromJson(
//     Map<String, dynamic> json,
//     List<Category> categories,
//   ) {
//     List<String> sub = [];
//     List<OrderImage> images = [];
//     List<OrderOffer> offers = [];
//     var cat = categories.singleWhere((element) => element.id == json['id']);
//     for (var elemen in json['order_subservices']) {
//       var a = elemen['subcategory_id'];
//       var b = cat.subcategories.where((el) => el.id == a).toList();
//       var c = b.firstOrNull?.translations.firstOrNull?.name ?? "";
//       sub.add(c);
//     }
//     for (var element in json['order_images']) {
//       images.add(OrderImage.fromJson(element));
//     }
//     for (var element in json['offers']) {
//       offers.add(OrderOffer.fromJson(element));
//     }

//     return OrderData(
//       categoryName: cat.translations.firstOrNull?.name ?? "",
//       orderSubservices: sub,
//       technicianId: json['technician_id'],
//       areaId: json['area_id'],
//       categoryId: json['category_id'],
//       clientId: json['client_id'],
//       details: json['details'],
//       governorateId: json['governorate_id'],
//       id: json['id'],
//       lat: double.parse(json['lat'].toString()),
//       long: double.parse(json['long'].toString()),
//       status: json['status'],
//       updatedAt: DateTime.parse(json['updated_at'].toString()),
//       createdAt: DateTime.parse(json['created_at'].toString()),
//       images: images,
//       offers: offers,
//       address: json['address'],
//     );
//   }
// }

// class OrderImage {
//   late int id;
//   late String path;

//   OrderImage({required this.id, required this.path});

//   factory OrderImage.fromJson(Map<String, dynamic> json) {
//     return OrderImage(id: json['id'], path: json['image_path']);
//   }
// }

// class OrderOffer {
//   late int id;
//   late int technicianId;
//   late String status;
//   late String? note;
//   late DateTime createdAt;
//   late String name;
//   late String profileImage;
//   OrderOffer({
//     required this.createdAt,
//     required this.id,
//     required this.name,
//     required this.note,
//     required this.profileImage,
//     required this.status,
//     required this.technicianId,
//   });
//   factory OrderOffer.fromJson(Map<String, dynamic> json) {
//     return OrderOffer(
//       createdAt: DateTime.parse(json['created_at'].toString()),
//       id: json['id'],
//       name: json['technician']['name'],
//       note: json['note'],
//       profileImage: json['technician']['profile_image'],
//       status: json['status'],
//       technicianId: json['technician_id'],
//     );
//   }
// }
