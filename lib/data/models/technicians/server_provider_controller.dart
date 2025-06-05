import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/model/auth_model/servise_provider_model.dart';
import 'package:osta_app/data/model/help_category_model/help_category_model.dart';
import 'package:osta_app/data/models/favorites/favorites.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/home_client_screen.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ServerProviderController {
  Future<bool> checkProfile() async {
    var responce = await Api.dioWithToken.get(Api.checkProfile).catchError((
      error,
    ) {
      return dio.Response(
        requestOptions: dio.RequestOptions(path: Api.checkProfile),
        statusCode: 500,
        statusMessage: error.response.data['error'],
      );
    });

    if (responce.statusCode == 200) {
      return true;
    }
    return false;
  }

  Future<bool> completeProfile(ServiseProviderModel sp) async {
    List<dio.MultipartFile> listImage = [];
    listImage.add(
      await dio.MultipartFile.fromFile(
        sp.document?.path ?? "",
        filename: sp.document?.name,
      ),
    );

    var body = dio.FormData.fromMap({
      'provider_type': sp.providerType,
      'name': sp.name,
      'category_id': sp.categoryId,
      'governorate_id': sp.governorateId,
      'area_id': sp.areaId,
      'document': listImage,
    });
    for (var i = 0; i < sp.subcategories!.length; i++) {
      body.fields.add(
        MapEntry('subcategories[$i]', sp.subcategories![i].toString()),
      );
    }
    var responce = await Api.dioWithToken
        .post(Api.completeProfile, data: body)
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 200) {
      return true;
    }
    return false;
  }

  Future<bool> completeAdditionalInfo(ServiseProviderModel sp) async {
    List<dio.MultipartFile> listImage = [];
    listImage.add(
      await dio.MultipartFile.fromFile(
        sp.profileImage!.path,
        filename: sp.profileImage!.name,
      ),
    );
    var body = dio.FormData.fromMap({
      'profile_image': listImage,
      'description': sp.description,
    });
    for (var i = 0; i < sp.features!.length; i++) {
      body.fields.add(MapEntry('features[$i]', sp.features![i].toString()));
    }
    for (var i = 0; i < sp.questions!.length; i++) {
      body.fields.add(
        MapEntry(
          'questions[$i][question]',
          sp.questions![i]['question'].toString(),
        ),
      );
      body.fields.add(
        MapEntry(
          'questions[$i][answer]',
          sp.questions![i]['answer'].toString(),
        ),
      );
    }
    var responce = await Api.dioWithToken
        .post(Api.completeAdditionalInfo, data: body)
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 200) {
      return true;
    }
    return false;
  }

  Future<List<HelpCategoryModel>> getServerProviderfeatures() async {
    var responce = await Api.dioWithOutToken.get(Api.getFeatures);
    List<HelpCategoryModel> list = [];
    if (responce.statusCode == 200) {
      list =
          (responce.data['data'] as List)
              .map((e) => HelpCategoryModel.fromJson(e))
              .toList();
    }
    return list;
  }

  Future<List<TechnicianProfile>> getServerProvederByRate() async {
    var responce = await Api.dioWithOutToken
        .get(Api.topRatedTechnicians)
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 200) {
      return (responce.data['data'] as List)
          .map((e) => TechnicianProfile.fromJson(e))
          .toList();
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return [];
    }
  }

  Future<List<TechnicianProfile>> getServerProvederByLocation() async {
    var check = await Geolocator.checkPermission();
    Position position = Position(
      longitude: 0,
      latitude: 0,
      timestamp: DateTime.now(),
      accuracy: 0,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    );
    if (check == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    check = await Geolocator.checkPermission();
    if (check != LocationPermission.denied) {
      position = await Geolocator.getCurrentPosition();
    }
    var responce = await Api.dioWithOutToken
        .get(Api.loctionTechnicians(position.altitude, position.longitude))
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 200) {
      return (responce.data['data'] as List)
          .map((e) => TechnicianProfile.fromJson(e))
          .toList();
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return [];
    }
  }

  Future<TechnicianProfile?> getServerProvederByRegion(
    BuildContext context,
  ) async {
    var responce = await Api.dioWithOutToken
        .get(
          Api.regionTechnicians(
            BlocProvider.of<HomeCubit>(context).regionId ?? 0,
            BlocProvider.of<HomeCubit>(context).areaId ?? 0,
          ),
        )
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 200) {
      return TechnicianProfile.fromJson(responce.data);
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return null;
    }
  }

  Future<TechnicianProfile?> getServerProvederFilterByRegionAndCat(
    int region,
    int area,
    int subCat,
  ) async {
    Map<String, dynamic> body = {
      'subcategory_id': subCat,
      'language_code': 'ar',
      'governorate_id': region,
      'area_id': area,
    };
    var responce = await Api.dioWithOutToken
        .get(Api.techniciansbyfilters, data: body)
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 200) {
      return TechnicianProfile.fromJson(responce.data);
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return null;
    }
  }

  Future<TechnicianProfile?> getServerProvederFilterByText(String text) async {
    var responce = await Api.dioWithOutToken
        .get(Api.techniciansbyfiltersByText(text))
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 200) {
      return TechnicianProfile.fromJson(responce.data);
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return null;
    }
  }

  Future<List<Favorite>> getServerProvederFavorite() async {
    List<Favorite> list = [];
    var response = await Api.dioWithToken.get(Api.getFavorite);
    if (response.statusCode == 200) {
      for (var element in response.data) {
        list.add(Favorite.fromJson(element));
      }
    }
    return list;
  }

  Future<String?> addServerProvederToFavorite(int id) async {
    progressDialog();
    var storage = GetStorage();
    if (storage.read('token') == null) {
      getTo(LoginScreen(screen: HomeClientScreen()));
    } else {
      var response = await Api.dioWithToken
          .post(Api.addToFavorite(id))
          .catchError((error) {
            Get.back();
            return dio.Response(
              requestOptions: dio.RequestOptions(path: Api.register),
              statusCode: 500,
              statusMessage: error.response.data[error],
            );
          });
      if (response.statusCode == 200) {
        Get.back();
        return response.data['message'];
      }
    }
    Get.back();
    return null;
  }
}

// class Technician {
//   late int? id;
//   late String? name;
//   late String? profileImage;
//   late double? avrRate;
//   late int? numRate;
//   late AreaLoccation? region;
//   late AreaLoccation? area;
//   late List<Services>? services;
//   late String? location;

//   Technician({
//     required this.id,
//     required this.name,
//     this.profileImage,
//     this.avrRate,
//     this.numRate,
//     this.location,
//     this.area,
//     this.region,
//     this.services,
//   });

//   factory Technician.fromJson(Map<String, dynamic> json) {
//     return Technician(
//       id: json['id'],
//       name: json['name'],
//       profileImage: json['profile_image'],
//       avrRate: (json['avrRate'] as num?)?.toDouble(),
//       numRate: json['numRate'],
//       location: json['address'],
//       services:
//           (json['services'] as List).map((e) => Services.fromJson(e)).toList(),
//       area: AreaLoccation.fromJson(json['area']),
//       region: AreaLoccation.fromJson(json['region']),
//     );
//   }
// }

// class AreaLoccation {
//   late int? id;
//   late String? name;
//   AreaLoccation({required this.id, required this.name});
//   factory AreaLoccation.fromJson(Map<String?, dynamic>? json) {
//     // var a = 0;
//     return AreaLoccation(id: json?['id'], name: json?['name']);
//   }
// }

// class Services {
//   late String? category;
//   late String? subCategory;
//   Services({required this.category, required this.subCategory});
//   factory Services.fromJson(Map<String, dynamic> json) {
//     return Services(
//       category: json['category_name'],
//       subCategory: json['subcategory_name'],
//     );
//   }
// }

// class TechnicianResponse {
//   final bool? status;
//   final List<Technician>? data;

//   TechnicianResponse({required this.status, required this.data});

//   factory TechnicianResponse.fromJson(Map<String, dynamic> json) {
//     var list = [];
//     for (var element in json['data']) {
//       list.add(Technician.fromJson(element));
//     }
//     return TechnicianResponse(
//       status: json['status'],
//       data: (json['data'] as List).map((i) => Technician.fromJson(i)).toList(),
//     );
//   }
// }
