import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/model/help_category_model/help_category_model.dart';
import 'package:osta_app/data/models/favorites/favorites.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/models/technicians/update_profile_technician.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/home_client_screen.dart';
import 'package:osta_app/screen/service_provider_screen/service_provider_setting.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ServerProviderController {
  final String _url = '/api/technician/update-profile';
  // Future<bool> checkProfile(BuildContext context) async {
  //   if (await BlocProvider.of<AuthCubit>(context).checkToken()) {
  //     var responce = await Api.dioWithToken.get(Api.checkProfile).catchError((
  //       error,
  //     ) {
  //       return dio.Response(
  //         requestOptions: dio.RequestOptions(path: Api.checkProfile),
  //         statusCode: 500,
  //         statusMessage: error.response.data["message"],
  //       );
  //     });
  //
  //     if (responce.statusCode == 200) {
  //       var storage = GetStorage();
  //       storage.write('tId', responce.data['technician_id']);
  //       return true;
  //     }
  //     return false;
  //   } else {
  //     getOffAll(LoginScreen(screen: ServiceProviderSetting()));
  //     return false;
  //   }
  // }
  Future<bool> checkProfile(BuildContext context) async {
    if (await BlocProvider.of<AuthCubit>(context).checkToken()) {


      print('🛡️ Dio headers: ${Api.dioWithToken.options.headers}');

      final response = await Api.dioWithToken.get(Api.checkProfile).catchError((error) {
        print('❌ checkProfile error: ${error.runtimeType}');
        print('❌ checkProfile error details: ${error.toString()}');
        print('❌ checkProfile error response: ${error.response?.data}');
        return dio.Response(
          requestOptions: dio.RequestOptions(path: Api.checkProfile),
          statusCode: 500,
          statusMessage: error.response?.data["message"],
        );
      });

      print('🔎 Raw response: ${response}');
      print('📦 Full response: ${response.data}');

      if (response.statusCode == 200) {
        final data = response.data;

        if (data != null && data['technician_id'] != null) {
          print('✅ technician_id = ${data['technician_id']}');
          GetStorage().write('tId', data['technician_id']);
          return true;
        } else {
          print('⚠️ technician_id not found in response');
        }
      }

      return false;
    } else {
      getOffAll(LoginScreen(screen: ServiceProviderSetting()));
      return false;
    }
  }



  Future<bool> updateProfileTechnician(UpdateProfileTechnician sp) async {
    var body = await sp.toFormData();
    // var responce = await Api.dioWithToken.post(_url, data: body).catchError((
    //   error,
    // ) {
    //   return dio.Response(
    //     requestOptions: dio.RequestOptions(path: _url),
    //     statusCode: 500,
    //     statusMessage: error.response.data['error'],
    //   );
    // });
    var responce = await Api.dioWithToken.post(_url, data: body).catchError((error) {

      print('🔐 Token: ${GetStorage().read('token')}');
      print('🧨 Error caught in updateProfileTechnician:');
      print(error.response?.data); // اطبعي كل الداتا اللي راجعة


      return dio.Response(
        requestOptions: dio.RequestOptions(path: _url),
        statusCode: 500,
        statusMessage: error.response?.data.toString(), // متحطيش data['error']
      );
    });
    print('👤 User Profile Check: ${responce.data}');
    // ✅ هنا الإضافة
    if (responce.statusCode == 200) {
      return true;
    }

    Get.snackbar('خطأ', responce.statusMessage.toString());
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
      // Map<String, dynamic> a = responce.data['data'];
      // List<TechnicianProfile> list = [];
      // for (var i = 0; i < a.length; i++) {
      //   list.add(TechnicianProfile.fromJson((a.entries.elementAt(i).value)));
      // }
      Map<String, dynamic> a = responce.data['data'];
      List<TechnicianProfile> list = a.values
          .map((e) => TechnicianProfile.fromJson(e))
          .toList();

      return list;
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return [];
    }
  }

  // Future<List<TechnicianProfile>> getServerProvederByLocation() async {
  //   var check = await Geolocator.checkPermission();
  //   Position position = Position(
  //     longitude: 0,
  //     latitude: 0,
  //     timestamp: DateTime.now(),
  //     accuracy: 0,
  //     altitude: 0,
  //     altitudeAccuracy: 0,
  //     heading: 0,
  //     headingAccuracy: 0,
  //     speed: 0,
  //     speedAccuracy: 0,
  //   );
  //   if (check == LocationPermission.denied) {
  //     await Geolocator.requestPermission();
  //   }
  //   check = await Geolocator.checkPermission();
  //   if (check != LocationPermission.denied) {
  //     position = await Geolocator.getCurrentPosition();
  //   }
  //   print("📍 Current location: lat=${position.latitude}, lng=${position.longitude}");
  //   var responce = await Api.dioWithOutToken
  //       .get(Api.loctionTechnicians(position.altitude, position.longitude))
  //       .catchError((error) {
  //         return dio.Response(
  //           requestOptions: dio.RequestOptions(path: Api.register),
  //           statusCode: 500,
  //           statusMessage: error.response.data['error'],
  //         );
  //       });
  //   if (responce.statusCode == 200) {
  //     return (responce.data['data'] as List)
  //         .map((e) => TechnicianProfile.fromJson(e))
  //         .toList();
  //   } else {
  //     Get.snackbar('خطأ', responce.statusMessage ?? "");
  //     return [];
  //   }
  // }
  Future<List<TechnicianProfile>> getServerProviderByLocation() async {
    List<String>? cachedCategories = [];
    final box = GetStorage();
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

    print("📍 Current location: lat=${position.latitude}, lng=${position.longitude}");

    var responce = await Api.dioWithOutToken
        .get(Api.loctionTechnicians(position.latitude, position.longitude))
        .catchError((error) {
      return dio.Response(
        requestOptions: dio.RequestOptions(path: Api.register),
        statusCode: 500,
        statusMessage: error.response.data['error'],
      );
    });

    if (responce.statusCode == 200) {
      print("🛬 Raw Response Data: ${responce.data}");

      final List rawList = responce.data['data'];
      final providers = rawList.map((e) => TechnicianProfile.fromJson(e)).toList();

      // 🟡 استخراج الكاتيجريز
      final categories = providers
          .expand((provider) => provider.services ?? [])
          .map((service) => service.categoryName?.trim().toLowerCase() ?? '')
          .where((name) => name.isNotEmpty)
          .toSet()
          .toList();
      cachedCategories = categories.cast<String>();
      // 🟢 التخزين
      box.write('cachedCategories', cachedCategories);
      box.write('cachedTechnicians', rawList);

      print("✅ Cached Categories: $cachedCategories");

      return providers;
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return [];
    }
  }



  Future<List<TechnicianProfile>> getServerProvederByRegion(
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
    List<TechnicianProfile> list = [];
    if (responce.statusCode == 200) {
      list =
          (responce.data['data'] as List)
              .map((e) => TechnicianProfile.fromJson(e))
              .toList();
      return list;
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return list;
    }
  }

  Future<List<TechnicianProfile>> getServerProvederFilterByRegion({
    required int regionId,
    required int areaId,
  }) async {
    try {
      final response = await Api.dioWithOutToken.get(
        Api.regionTechnicians(regionId, areaId),
      );

      if (response.statusCode == 200) {
        final data = response.data['data'];
        print('🔍 Raw data: ${response.data['data']}');
        if (data is List) {
          return data.map((e) => TechnicianProfile.fromJson(e)).toList();
        } else {
          throw Exception('البيانات غير متوقعة');
        }
      } else {
        throw Exception(response.statusMessage ?? 'خطأ في الاتصال بالسيرفر');
      }
    } catch (error) {
      print("❌ Error in getServerProvederFilterByRegion: $error");
      rethrow; // دا هيرجّع الخطأ لـ FutureBuilder ويخلّي snapshot.hasError = true
    }
  }


  Future<List<TechnicianProfile>> getServerProvederFilterByRegionAndCat(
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
        .get(Api.techniciansbyfilters, queryParameters: body)
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['message'],
          );
        });
    List<TechnicianProfile> list = [];
    if (responce.statusCode == 200) {
      list =
          (responce.data['data'] as List)
              .map((e) => TechnicianProfile.fromJson(e))
              .toList();
      return list;
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return list;
    }
  }

  Future<List<TechnicianProfile>> getServerProvederFilterByText(
    String text,
  ) async {
    var responce = await Api.dioWithOutToken
        .get(Api.techniciansbyfiltersByText(text))
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(
              path: Api.techniciansbyfiltersByText(text),
            ),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    List<TechnicianProfile> list = [];
    if (responce.statusCode == 200) {
      list =
          (responce.data['data'] as List)
              .map((e) => TechnicianProfile.fromJson(e))
              .toList();
      return list;
    } else {
      Get.snackbar('خطأ', responce.statusMessage ?? "");
      return list;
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
  Future<List<TechnicianProfile>> searchTechnicians(String query) async {
    final response = await dio.Dio().get(
      '${Api.searchTextInput}',
      queryParameters: {
        'query': query,
      },
    );

    if (response.statusCode == 200) {
      List<dynamic> data = response.data['data'];
      return data.map((e) => TechnicianProfile.fromJson(e)).toList();
    } else {
      throw Exception('لا يوجد نتائج مماثلة');
    }
  }


}
