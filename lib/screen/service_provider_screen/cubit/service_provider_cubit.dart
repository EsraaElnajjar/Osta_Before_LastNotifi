import 'dart:io';
import 'package:get_storage/get_storage.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/model/help_category_model/help_category_model.dart';
import 'package:osta_app/data/models/technicians/server_provider_controller.dart';
import 'package:osta_app/data/models/categories/categories.dart';
import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';
import 'package:osta_app/data/models/governorates/cubit/governorates_cubit.dart';
import 'package:osta_app/data/models/governorates/governorates.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/models/technicians/update_profile_technician.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/chat/chat_screen.dart';
import 'package:osta_app/screen/home_screen/cubit/home_cubit.dart';
import 'package:osta_app/screen/home_screen/home_server_provider.dart';
import 'package:osta_app/screen/service_provider_screen/add_service.dart';
import 'package:osta_app/screen/service_provider_screen/service_provider_setting_2.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
part 'service_provider_state.dart';

class ServiceProviderCubit extends Cubit<ServiceProviderState> {
  ServiceProviderCubit() : super(ServiceProviderInitial());
  Set<Marker> markers = {};
  int qutionNumber = 1;
  bool type = true;
  List<Governorate> region = [];
  List<AreaRegion> areas = [];
  //get from home
  List<HelpCategoryModel> getListCategory = [];
  List<HelpCategoryModel> getListSubCategory = [];
  List<HelpCategoryModel> activeListCategory = [];
  List<HelpCategoryModel> activeListSubCategory = [];
  List<HelpCategoryModel> getListFeatures = [];
  List<HelpCategoryModel> activeListfeatures = [];
  List<Category> category = [];
  XFile? mediaList;
  XFile? profileImage;
  LatLng? location;
  UpdateProfileTechnician serviseProviderModel = UpdateProfileTechnician(
    providerType: 'company',
  );
  void chatWithServiceProveder(
    int userId,
    String userName,
    String userImage,
    bool withUserId,
    int serviceProviderId,
  ) => getTo(ChatScreen(userId: userId, withUserId: withUserId));

  void addToActiveCategory(int id) async {
    // if (activeListCategory.isEmpty) {
    if (activeListCategory.isNotEmpty) {
      getListCategory.add(activeListCategory.first);
      activeListCategory.clear();
      getListSubCategory.clear();
      activeListSubCategory.clear();
    }
    getListCategory.removeWhere((element) => element.id == id);
    var cat = category.firstWhere((element) => element.id == id);
    activeListCategory.add(
      HelpCategoryModel(
        id: cat.id,
        name: cat.translations.firstOrNull?.name ?? "",
      ),
    );
    serviseProviderModel.categoryId = cat.id;
    for (var element in cat.subcategories) {
      getListSubCategory.add(
        HelpCategoryModel(
          id: element.id,
          name: element.translations.firstOrNull?.name ?? "",
        ),
      );
    }
    emit(ChangeCategory());
    // } else {
    //   Get.snackbar('ملاحظة', 'لا يمكن اضافة اكثر من صنف واحد');
    // }
  }

  void removeFromActiveCategory(int id) {
    activeListCategory.removeWhere((element) => element.id == id);
    var cat = category.firstWhere((element) => element.id == id);
    getListCategory.add(
      HelpCategoryModel(
        id: cat.id,
        name: cat.translations.firstOrNull?.name ?? "",
      ),
    );
    getListSubCategory = [];
    activeListSubCategory = [];
    // for (var element in category
    //         .where((element) =>
    //             (element.translations.firstOrNull?.name ?? "") == id)
    //         .firstOrNull
    //         ?.subcategories ??
    //     []) {
    //   serviseProviderModel.categoryId == null;
    //   getListSubCategory.removeWhere(
    //       (el) => element.translations.firstOrNull?.name ?? "" == el);
    // }
    emit(ChangeCategory());
  }

  void addToSubActiveCategory(int id) {
    getListSubCategory.removeWhere((element) => element.id == id);
    var cat = category.firstWhere(
      (element) => element.id == serviseProviderModel.categoryId,
    );
    var subCat = cat.subcategories.firstWhere((element) => element.id == id);
    activeListSubCategory.add(
      HelpCategoryModel(
        id: subCat.id,
        name: subCat.translations.firstOrNull?.name ?? "",
      ),
    );
    serviseProviderModel.subcategories ??= [];
    serviseProviderModel.subcategories!.add(subCat.id);
    // var cat = category
    //     .where((element) => element.id == serviseProviderModel.categoryId)
    //     .firstOrNull;
    // var subCategory = cat?.subcategories
    //     .where((element) => element.translations.first.name == text);
    // var subid = subCategory?.firstOrNull?.categoryId;
    // if (subid != null) {
    //   if (serviseProviderModel.subcategories == null) {
    //     serviseProviderModel.subcategories = [];
    //     serviseProviderModel.subcategories!.add(subid);
    //   } else {
    //     serviseProviderModel.subcategories!.add(subid);
    //   }
    // }
    emit(ChangeCategory());
  }

  void removeFromSubActiveCategory(int id) {
    activeListSubCategory.removeWhere((element) => element.id == id);
    var cat = category.firstWhere(
      (element) => element.id == serviseProviderModel.categoryId,
    );
    var subCat = cat.subcategories.firstWhere((element) => element.id == id);
    getListSubCategory.add(
      HelpCategoryModel(
        id: subCat.id,
        name: subCat.translations.firstOrNull?.name ?? "",
      ),
    );
    emit(ChangeCategory());
  }

  void changeLocation(LatLng latLng) {
    markers.clear();
    markers.add(Marker(markerId: MarkerId('my'), position: latLng));
    location = latLng;
    emit(ChangeLoction());
  }

  List<Widget> buildListWidget(
    List<HelpCategoryModel> list,
    bool active,
    String type, {
    TechnicianProfile? technician,
  }) {
    List<Widget> l = [];
    switch (type) {
      case "addCategory":
        {
          l.add(SizedBox(height: 19));
          for (var element in list) {
            bool check =
                technician == null ||
                technician.services!.any(
                  (ele) => ele.categoryName == element.name,
                );
            l.addIf(
              check,
              ServiesTextWidget(
                text: element.name,
                active: active,
                press: () => removeFromActiveCategory(element.id),
              ),
            );
          }
        }
      case "removeCategory":
        {
          for (var element in list) {
            bool check =
                technician == null ||
                technician.services!.any(
                  (ele) => ele.categoryName == element.name,
                );
            l.addIf(
              check,
              ServiesTextWidget(
                text: element.name,
                active: active,
                press: () => addToActiveCategory(element.id),
              ),
            );
          }
        }
      case "addSubCategory":
        {
          l.add(SizedBox(height: 19));
          for (var element in list) {
            bool check =
                technician == null ||
                technician.services!.any(
                  (ele) => ele.subcategoryName == element.name,
                );
            l.addIf(
              check,
              ServiesTextWidget(
                text: element.name,
                active: active,
                press: () => removeFromSubActiveCategory(element.id),
              ),
            );
          }
        }
      case "removeSubCategory":
        {
          for (var element in list) {
            bool check =
                technician == null ||
                technician.services!.any(
                  (ele) => ele.subcategoryName == element.name,
                );
            l.addIf(
              check,
              ServiesTextWidget(
                text: element.name,
                active: active,
                press: () => addToSubActiveCategory(element.id),
              ),
            );
          }
        }
      case "addFeatures":
        {
          l.add(SizedBox(height: 19));
          for (var element in list) {
            bool check =
                technician == null ||
                technician.services!.any(
                  (ele) => ele.categoryName == element.name,
                );
            l.addIf(
              check,
              ServiesTextWidget(
                text: element.name,
                active: active,
                press: () => deleteFeatures(element.id),
              ),
            );
          }
        }
      case "removeFeatures":
        {
          for (var element in list) {
            bool check =
                technician == null ||
                technician.services!.any(
                  (ele) => ele.categoryName == element.name,
                );
            l.addIf(
              check,
              ServiesTextWidget(
                text: element.name,
                active: active,
                press: () => addFeatures(element.id),
              ),
            );
          }
        }
    }
    return l;
  }

  void addNewQution({bool? delete, int? index}) {
    if (delete == null) {
      qutionNumber++;
      serviseProviderModel.questions!.add({});
    } else {
      qutionNumber--;
      serviseProviderModel.questions!.removeAt(index!);
    }
    emit(AddQution());
  }

  Future getRegion(BuildContext context) async {
    if (region.isEmpty) {
      region =
          await BlocProvider.of<GovernoratesCubit>(context).getGovernorate();
    }
  }

  void changeRegion(BuildContext context, int id) {
    BlocProvider.of<GovernoratesCubit>(context).changeGovernorate(id);
    serviseProviderModel.governorateId = id;
    emit(ChangeArea());
  }

  Future getCategory(BuildContext context) async {
    getListCategory.clear();
    category =
        await BlocProvider.of<CategoriesCubit>(context).getcategoryList();
    for (var element in category) {
      getListCategory.add(
        HelpCategoryModel(
          id: element.id,
          name: element.translations.firstOrNull?.name ?? "",
        ),
      );
    }
  }

  void clearList() {
    getListCategory = [];
    getListSubCategory = [];
    activeListCategory = [];
    activeListSubCategory = [];
    category = [];
    serviseProviderModel = UpdateProfileTechnician();
  }

  void changeType(bool isCompany) {
    type = isCompany;
    isCompany
        ? serviseProviderModel.providerType = "company"
        : serviseProviderModel.providerType = 'individual';
    emit(ChangeType());
  }

  void uplodeImage() async {
    var image = ImagePicker();
    var list = await image.pickImage(source: ImageSource.gallery);
    mediaList = list;
    serviseProviderModel.document = mediaList;
    emit(AddImage());
  }

  void uplodeProfileImage() async {
    var image = ImagePicker();
    var im = await image.pickImage(source: ImageSource.gallery);
    profileImage = im;
    serviseProviderModel.profileImage = profileImage;
    emit(AddImage());
  }

  void showImage(BuildContext context, bool fromNet) async {
    if (context.mounted) {
      Get.dialog(
        AlertDialog(
          contentPadding: EdgeInsets.zero,
          content: Stack(
            children: [
              SizedBox(
                // ignore: use_build_context_synchronously
                width: MediaQuery.sizeOf(context).width - 60,
                child:
                    fromNet
                        ? Image.memory(await mediaList!.readAsBytes())
                        : Image.file(File(mediaList?.path ?? "")),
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
                          mediaList = null;
                          serviseProviderModel.document = mediaList;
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
  }

  Future<void> getFeatures() async {
    if (getListFeatures.isEmpty && activeListfeatures.isEmpty) {
      getListFeatures =
          await ServerProviderController().getServerProviderfeatures();
    }
    emit(AddFeatures());
  }

  void addFeatures(int id) async {
    activeListfeatures.add(
      getListFeatures.singleWhere((element) => element.id == id),
    );
    getListFeatures.removeWhere((element) => element.id == id);
    serviseProviderModel.features ??= [];
    serviseProviderModel.features!.add(id);
    emit(AddFeatures());
  }

  void deleteFeatures(int id) async {
    getListFeatures.add(
      activeListfeatures.singleWhere((element) => element.id == id),
    );
    activeListfeatures.removeWhere((element) => element.id == id);
    serviseProviderModel.features!.removeWhere((element) => element == id);
    emit(AddFeatures());
  }

  void addQution(int index, String qution, String answer) async {
    serviseProviderModel.questions ??= [];
    if (index == 0 && serviseProviderModel.questions!.isEmpty) {
      serviseProviderModel.questions!.add({
        'question': qution,
        'answer': answer,
      });
    } else {
      serviseProviderModel.questions![index] = {
        'question': qution,
        'answer': answer,
      };
    }
  }

  // void contenueBotton(BuildContext context, TechnicianProfile? technician) {
  //   serviseProviderModel.governorateId =
  //       BlocProvider.of<HomeCubit>(context).regionId;
  //   serviseProviderModel.areaId = BlocProvider.of<HomeCubit>(context).areaId;
  //   if (serviseProviderModel.categoryId == null) {
  //     Get.snackbar(
  //       'خطأ',
  //       'الرجاء اخيار صنف',
  //       colorText: ColorManager.white,
  //       backgroundColor: ColorManager.red,
  //     );
  //   } else if (serviseProviderModel.subcategories?.isEmpty ?? true) {
  //     Get.snackbar(
  //       'خطأ',
  //       'الرجاء اخيار صنف فرعي',
  //       colorText: ColorManager.white,
  //       backgroundColor: ColorManager.red,
  //     );
  //   } else if (serviseProviderModel.governorateId == null) {
  //     Get.snackbar(
  //       'خطأ',
  //       'الرجاء اخيار محافظة',
  //       colorText: ColorManager.white,
  //       backgroundColor: ColorManager.red,
  //     );
  //   } else if (serviseProviderModel.areaId == null) {
  //     Get.snackbar(
  //       'خطأ',
  //       'الرجاء اخيار منطقة',
  //       colorText: ColorManager.white,
  //       backgroundColor: ColorManager.red,
  //     );
  //   } else if (serviseProviderModel.document == null) {
  //     Get.snackbar(
  //       'خطأ',
  //       'الرجاء تحميل مرفق واحد على الاٌقل',
  //       colorText: ColorManager.white,
  //       backgroundColor: ColorManager.red,
  //     );
  //   } else {
  //     getTo(ServiceProviderSetting2(technician: technician));
  //   }
  // }
  void contenueBotton(BuildContext context, TechnicianProfile? technician) {
    serviseProviderModel.governorateId =
        BlocProvider.of<HomeCubit>(context).regionId;
    serviseProviderModel.areaId = BlocProvider.of<HomeCubit>(context).areaId;

    if (serviseProviderModel.categoryId == null) {
      Get.snackbar('خطأ', 'الرجاء اخيار صنف',
          colorText: ColorManager.white, backgroundColor: ColorManager.red);
    }
    else if (serviseProviderModel.subcategories?.isEmpty ?? true) {
      Get.snackbar('خطأ', 'الرجاء اخيار صنف فرعي',
          colorText: ColorManager.white, backgroundColor: ColorManager.red);
    }
    else if (serviseProviderModel.address == null || serviseProviderModel.address!.trim().isEmpty) {
      Get.snackbar('خطأ', 'الرجاء إدخال العنوان بالتفصيل',
          colorText: ColorManager.white, backgroundColor: ColorManager.red);
    }
    else if (serviseProviderModel.governorateId == null || serviseProviderModel.governorateId! <= 0) {
      Get.snackbar('خطأ', 'الرجاء اختيار محافظة',
          colorText: ColorManager.white, backgroundColor: ColorManager.red);
    }
    else if (serviseProviderModel.areaId == null || serviseProviderModel.areaId! <= 0) {
      Get.snackbar('خطأ', 'الرجاء اختيار منطقة',
          colorText: ColorManager.white, backgroundColor: ColorManager.red);
    }
    else if (serviseProviderModel.document == null) {
      Get.snackbar('خطأ', 'الرجاء تحميل مرفق واحد على الاٌقل',
          colorText: ColorManager.white, backgroundColor: ColorManager.red);
    }
    else {
      getTo(ServiceProviderSetting2(technician: technician));
    }
  }


  void saveInfo() async {
    if (serviseProviderModel.profileImage == null) {
      Get.snackbar(
        'خطأ',
        'الرجاء اختيار صورة شخصية',
        colorText: ColorManager.white,
        backgroundColor: ColorManager.red,
      );
    } else if (serviseProviderModel.name?.isEmpty ?? true) {
      Get.snackbar(
        'خطأ',
        'الرجاءادخال الاسم',
        colorText: ColorManager.white,
        backgroundColor: ColorManager.red,
      );
    } else if (serviseProviderModel.description?.isEmpty ?? true) {
      Get.snackbar(
        'خطأ',
        'الرجاء ادخال الوصف',
        colorText: ColorManager.white,
        backgroundColor: ColorManager.red,
      );
    } else if (serviseProviderModel.features?.isEmpty ?? true) {
      Get.snackbar(
        'خطأ',
        'الرجاء تحديد الميزات',
        colorText: ColorManager.white,
        backgroundColor: ColorManager.red,
      );
    } else if (serviseProviderModel.questions?.isEmpty ?? true) {
      Get.snackbar(
        'خطأ',
        'الرجاء ادخال سؤال واحد على الأقل',
        colorText: ColorManager.white,
        backgroundColor: ColorManager.red,
      );
    } else {
      progressDialog();
      serviseProviderModel.lat = location?.latitude ?? 37.0;
      serviseProviderModel.long = location?.longitude ?? 37.0;
      if (serviseProviderModel.providerType?.isEmpty ?? true) {
        serviseProviderModel.providerType = "company";
      }
      var storge = GetStorage();
      var mobile = storge.read('phone');
      serviseProviderModel.phone = mobile;
      var bb = await ServerProviderController().updateProfileTechnician(
        serviseProviderModel,
      );
      if (bb) {
        getOffAll(HomeServerProvider());
        Get.snackbar('ملاحظة', 'تم تحديث معلومات الحساب بنجاح');
      } else {
        Get.back();
        Get.snackbar(
          'خطأ',
          'يوجد خطأ ما الرجاء الاتصال بالمسؤول',
          colorText: ColorManager.white,
          backgroundColor: ColorManager.red,
        );
      }
    }
  }

  Future<XFile?> getFile(String url) async {
    http.Response resp = await http.get(Uri.parse(Api.imagePath + url));
    if (resp.statusCode == 200) {
      var file = XFile.fromData(resp.bodyBytes);
      return file;
    }
    return null;
  }

  Future<void> autoFull(
    BuildContext context,
    TechnicianProfile? technician,
  ) async {
    //delete evry info add
    serviseProviderModel = UpdateProfileTechnician();
    if (technician != null) {
      await getFeatures();
      profileImage = await getFile(technician.profileImage ?? "");
      mediaList = await getFile(technician.documents ?? "");
      List<int> features = [];
      List<int> subcategories = [];
      List<Map<String, String>> qutions = [];
      Category? category;
      if (context.mounted) {
        category = BlocProvider.of<CategoriesCubit>(
          context,
        ).categoryList.firstWhereOrNull(
          (element) =>
              element.translations.first.name ==
              technician.services?.firstOrNull?.categoryName,
        );
      }
      addToActiveCategory(category!.id);
      for (var element in technician.features ?? []) {
        features.add(element.id);
        addFeatures(element.id);
      }
      for (var ele in technician.services ?? []) {
        var s = category.subcategories.firstWhereOrNull(
          (element) =>
              element.translations.firstOrNull?.name == ele.subcategoryName,
        );
        if (s != null) {
          subcategories.add(s.id);
          addToSubActiveCategory(s.id);
        }
      }
      for (int i = 0; i < (technician.faqs?.length ?? 0); i++) {
        qutions.add({
          'question': technician.faqs![i].question ?? "",
          'answer': technician.faqs![i].answer ?? "",
        });
        if (i == 0) {
          addQution(
            i,
            technician.faqs![i].question ?? "",
            technician.faqs![i].answer ?? "",
          );
        } else {
          addNewQution();
          addQution(
            i,
            technician.faqs![i].question ?? "",
            technician.faqs![i].answer ?? "",
          );
        }
      }
      if (context.mounted) {
        BlocProvider.of<HomeCubit>(context).regionId = technician.region?.id;
        BlocProvider.of<HomeCubit>(context).areaId = technician.area?.id;
        BlocProvider.of<GovernoratesCubit>(
          context,
        ).changeGovernorate(technician.region?.id, areaId: technician.area?.id);
      }
      qutionNumber = technician.faqs?.length ?? 1;
      serviseProviderModel = UpdateProfileTechnician(
        lat: technician.lat,
        long: technician.long,
        areaId: technician.area?.id,
        categoryId: category.id,
        description: technician.description,
        governorateId: technician.region?.id,
        name: technician.name,
        profileImage: profileImage,
        document: mediaList,
        features: features,
        subcategories: subcategories,
        questions: qutions,
        providerType: technician.type,
        address: technician.address,
        email: null,
      );
    }
    emit(DataReady());
  }
}
