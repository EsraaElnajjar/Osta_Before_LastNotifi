import 'package:http/http.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/model/help_category_model/help_category_model.dart';
import 'package:osta_app/data/models/order/order_controller.dart';
import 'package:osta_app/data/models/technicians/server_provider_controller.dart';
import 'package:osta_app/data/models/categories/categories.dart';
import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';
import 'package:osta_app/data/models/favorites/cubit/favorite_cubit.dart';
import 'package:osta_app/data/models/governorates/cubit/governorates_cubit.dart';
import 'package:osta_app/data/models/technicians/technicians_profile.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/data/setting/font_manager.dart';
import 'package:osta_app/data/setting/image_manager.dart';
import 'package:osta_app/data/local/languages/text_manager.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/Auth/profile_screen.dart';
import 'package:osta_app/screen/chat/all_chats_screen.dart';
import 'package:osta_app/screen/favorite_screen/favorite_screen.dart';
import 'package:osta_app/screen/filter_screen/filter_screen.dart';
import 'package:osta_app/screen/home_screen/home_client_screen.dart';
import 'package:osta_app/screen/home_screen/home_server_provider.dart';
import 'package:osta_app/screen/home_screen/widget/category_botton.dart';
import 'package:osta_app/screen/home_screen/widget/dialog.dart';
import 'package:osta_app/screen/home_screen/widget/notest_widget.dart';
import 'package:osta_app/screen/home_screen/widget/todo_widget.dart';
import 'package:osta_app/screen/offer/offer_claint_screen.dart';
import 'package:osta_app/screen/service_provider_screen/cubit/service_provider_cubit.dart';
import 'package:osta_app/screen/service_provider_screen/service_provider_screen.dart';
import 'package:osta_app/screen/widget/array_dropdown.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:osta_app/screen/widget/region_dropdown.dart';
import 'package:osta_app/screen/widget/transition_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/models/order/review.dart' as review;
import 'package:osta_app/data/hostting/api.dart';
import '../../../data/hostting/dio_helper.dart';
import '../../../data/models/order/order.dart';
part 'home_state.dart';


class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  int? regionId;
  int? areaId;
  int page = 0;
  int? catChoise;
  int? subCatChoise;
  List<HelpCategoryModel> textCategory = [];
  int textCategoryChaice = -1;
  List<TechnicianProfile> listServerProviderByLocation = [];
  List<TechnicianProfile> listServerProviderByLocationWithFilter = [];
  List<TechnicianProfile> listServerProviderByRate = [];
  int? categoryFilter;

  //appbar
  void alertButtom() {}

  void allMessageButtom() => getTo(AllChatsScreen());

  bool haveYouMessage() => true;

  void locationButton(BuildContext context) {
    dialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                'فلتر',
                style: FontManager.s12w700(color: ColorManager.primary),
              ),
              Icon(Icons.filter_alt, color: ColorManager.primary, size: 22),
            ],
          ),
          IconButton(
            onPressed: () => Get.back(),
            icon: Icon(Icons.close, size: 40),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [Text("اختر المحافظة", style: FontManager.s12w700())],
          ),
          SizedBox(height: 5),
          RegionDropdown(),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [Text("اختر المنطقة", style: FontManager.s12w700())],
          ),
          ArrayDropdown(),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              var storeg = GetStorage();
              var rr = BlocProvider
                  .of<GovernoratesCubit>(context)
                  .listGovernorate
                  .singleWhere((element) => element.id == regionId);
              var aa = rr.areas.singleWhere((element) => element.id == areaId);
              storeg.write("regionId", {'id': regionId, 'name': rr.name});
              storeg.write("areaId", {'id': areaId, 'name': aa.name});
              getOff(
                FilterScreen(
                  category: rr.name,
                  subCategory: aa.name,
                  type: 'region',
                  region:
                  BlocProvider
                      .of<ServiceProviderCubit>(
                    context,
                  )
                      .serviseProviderModel
                      .governorateId,
                  area:
                  BlocProvider
                      .of<ServiceProviderCubit>(
                    context,
                  )
                      .serviseProviderModel
                      .areaId,
                ),
              );
              emit(ChangeArea());
            },
            style: ButtonStyle(
              fixedSize: WidgetStatePropertyAll(
                Size(MediaQuery
                    .sizeOf(context)
                    .width - 60, 40),
              ),
            ),
            child: Text(
              "تم",
              style: FontManager.s12w700(color: ColorManager.white),
            ),
          ),
        ],
      ),
    );
  }

  String loctionText() {
    var storeg = GetStorage();
    var rr = storeg.read("regionId");
    var aa = storeg.read("areaId");
    if (rr == null || aa == null) {
      return "المحافظة -المدينة-الشارع أو المنطقة";
    }
    return "${rr['name']} - ${aa['name']}";
  }

  // void searchTextInput(String val) {
  //   getTo(FilterScreen(category: val, type: 'text'));
  // }

  // void searchTextInput(String val) {
  //   getTo(FilterScreen(
  //     category: val,
  //     type: 'text',
  //     text: val,
  //   ));
  // }
  static HomeCubit get(BuildContext context) =>
      BlocProvider.of<HomeCubit>(context);

  String? getToken() {
    final storage = GetStorage();
    return storage.read('token');
  }


  // void searchTechnicianOrders(String searchText) async {
  //   emit(LoadingSearchOrdersState());
  //
  //   try {
  //     final token = await getToken(); // لو دي موجودة عندك
  //     final response = await DioHelper.getData(
  //       url: Api.searchOrders,
  //       token: token,
  //       query: {'search': searchText},
  //     );
  //
  //     final orders = (response.data['data'] as List)
  //         .map((e) => Order.fromJsonWithoutContext(e))
  //         .toList();
  //
  //     emit(SuccessSearchOrdersState(orders));
  //   } catch (e) {
  //     print('❌ Error: $e');
  //     emit(ErrorSearchOrdersState());
  //   }
  // }
  Future<List<Order>> searchTechnicianOrders(String val) async {
    try {
      emit(LoadingSearchOrdersState());

      final response = await DioHelper.getData(
        url: Api.searchOrders,
        //query: {'search': val},
        query: {'query': val},

      );

      final orders = (response.data['data'] as List)
          .map((e) => Order.fromJsonWithoutContext(e))
          .toList();
      print("📦 response data: ${response.data}");


      emit(SuccessSearchOrdersState(orders));
      return orders;
    } catch (error) {
      print('❌ Error while fetching technician orders: $error');
      emit(ErrorSearchOrdersState());
      return [];
    }
  }

  void changePage(int index) {
    page = index;
    emit(ChangeBottomNavBar()); // أو state حسب اسم الستيت عندك
  }


  // Future<void> searchTextInput(String val) async {
  //   final type = GetStorage().read('type');
  //
  //   if (type == 'technical') {
  //      //HomeCubit.get(Get.context!).searchTechnicianOrders(val);
  //   //  final results = await HomeCubit.get(Get.context!).searchTechnicianOrders(
  //     //    val);
  //     final results = await HomeCubit.get(Get.context!).searchTechnicianOrders(val);
  //
  //
  //     getTo(FilterScreen(
  //       type: 'text',
  //       orders: results,
  //       category: '', // new param
  //     ));
  //   } else {
  //     getTo(FilterScreen(
  //       category: val,
  //       type: 'text',
  //       text: val,
  //     ));
  //   }
  // }
  Future<void> searchTextInput(String val) async {
    final type = GetStorage().read('type');

    if (type == 'technical') {
      final results = await HomeCubit.get(Get.context!).searchTechnicianOrders(val);

      getTo(FilterScreen(
        type: 'text',
        orders: results,
        category: '', // new param
      ));
    } else {
      getTo(FilterScreen(
        category: val,
        type: 'text',
        text: val,
      ));
    }
  }



  //ADS
  void adsButton(int? id) {
    getTo(ServiceProviderScreen(id: id ?? -1));
  }

  List<String> getAds() {
    return [ImageManager.ads, ImageManager.ads, ImageManager.ads];
  }

  //Category
  void categoriesButton(Category category,
      BuildContext context, {
        bool? isMoreButton,
      }) {
    if (category.subcategories.isEmpty) {
      getTo(
        FilterScreen(
          category: category.translations.firstOrNull?.name ?? "",
          type: 'regionSubCAt',
          region:
          BlocProvider
              .of<ServiceProviderCubit>(
            context,
          )
              .serviseProviderModel
              .governorateId,
          area:
          BlocProvider
              .of<ServiceProviderCubit>(
            context,
          )
              .serviseProviderModel
              .areaId,
          subCat: category.id,
        ),
      );
    } else {
      List<Widget> list = [];
      for (var element in category.subcategories) {
        list.add(
          BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              return CategoryBotton(
                isMoreBtton: true,
                id: element.id,
                press: () {
                  if (isMoreButton ?? false) {
                    changeSubCategoryInMoreButton(element.id);
                    categoryFilter = element.id;
                    Get.back();
                  } else {
                    getOff(
                      FilterScreen(
                        type: 'regionSubCAt',
                        category: category.translations.firstOrNull?.name ?? "",
                        subCategory:
                        element.translations.firstOrNull?.name ?? "",
                        subCat: element.id,
                      ),
                    );
                  }
                },
                image: Api.imagePath + element.icon,
                text: element.translations.firstOrNull?.name ?? "",
              );
            },
          ),
        );
      }
      dialog(
        title: Column(
          children: [
            SizedBox(
              height: 40,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.close, size: 25),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          category.translations.firstOrNull?.name ?? "",
                          style: FontManager.s16w700(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Text(
              TextManager.chooseSubCategory,
              style: FontManager.s14w400(color: ColorManager.grey),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [Wrap(children: list)],
          ),
        ),
      );
    }
  }

  void changeCategoryInMoreButton(int cat) {
    catChoise = cat;
    emit(ChangeCategory());
  }

  void changeSubCategoryInMoreButton(int cat) {
    subCatChoise = cat;
    emit(ChangeCategory());
  }

  void categoriesMoreButton(BuildContext context) {
    var categoryCubit = BlocProvider.of<CategoriesCubit>(context);
    catChoise = null;
    subCatChoise = null;
    Get.dialog(
      Dialog(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: ColorManager.white,
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(Icons.close, size: 30),
                      ),
                      // Row(
                      //   children: [
                      //     Text(
                      //       TextManager.filter,
                      //       style: FontManager.s12w700(
                      //         color: ColorManager.primary,
                      //       ),
                      //     ),
                      //     Icon(
                      //       Icons.filter_alt,
                      //       size: 22,
                      //       color: ColorManager.primary,
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                  Text(TextManager.byLocation, style: FontManager.s12w700()),
                  SizedBox(height: 20),
                  Text(
                    TextManager.byProvince,
                    style: FontManager.s12w700(color: ColorManager.primary),
                  ),
                  RegionDropdown(color: ColorManager.lightGrey),
                  SizedBox(height: 10),
                  Text(
                    TextManager.byCategory,
                    style: FontManager.s12w700(color: ColorManager.primary),
                  ),
                  ArrayDropdown(color: ColorManager.lightGrey),
                  SizedBox(height: 20),
                  Text(TextManager.byCategory, style: FontManager.s12w700()),
                  SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      color: ColorManager.lightGrey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.all(10),
                    height: 250,
                    child: Center(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 1,
                          mainAxisSpacing: 10,
                          mainAxisExtent: 90,
                        ),
                        itemCount: categoryCubit.categoryList.length,
                        itemBuilder:
                            (context, index) =>
                            InkWell(
                              onTap: () {
                                changeCategoryInMoreButton(
                                  categoryCubit.categoryList[index].id,
                                );
                                categoriesButton(
                                  categoryCubit.categoryList[index],
                                  context,
                                  isMoreButton: true,
                                );
                              },
                              child: Column(
                                children: [
                                  BlocBuilder<HomeCubit, HomeState>(
                                    builder: (context, state) {
                                      return Container(
                                        height: 64,
                                        width: 64,
                                        margin: EdgeInsets.all(5),
                                        padding: EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          border:
                                          categoryCubit
                                              .categoryList[index]
                                              .id ==
                                              catChoise
                                              ? Border.all(
                                            color: ColorManager.primary,
                                            width: 2,
                                          )
                                              : null,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          color: ColorManager.lightPrimary2,
                                        ),
                                        //صورة من api
                                        child: Center(
                                          child: SvgPicture.network(
                                            Api.imagePath +
                                                categoryCubit
                                                    .categoryList[index]
                                                    .icon,
                                            height: 36,
                                            width: 36,
                                            errorBuilder:
                                                (context, error, stackTrace) =>
                                                Icon(Icons.error),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  SizedBox(
                                    width: 60,
                                    child: Text(
                                      categoryCubit
                                          .categoryList[index]
                                          .translations
                                          .firstOrNull
                                          ?.name ??
                                          "",
                                      overflow: TextOverflow.ellipsis,
                                      style: FontManager.s11w400(
                                        color: ColorManager.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 36,
                    child: ElevatedButton(
                      onPressed: () {
                        getOff(
                          FilterScreen(
                            category: "",
                            type: 'regionSubCAt',
                            area:
                            BlocProvider
                                .of<ServiceProviderCubit>(
                              context,
                            )
                                .serviseProviderModel
                                .areaId,
                            region:
                            BlocProvider
                                .of<ServiceProviderCubit>(
                              context,
                            )
                                .serviseProviderModel
                                .governorateId,
                            subCat: categoryFilter,
                          ),
                        );
                      },
                      child: Text(
                        TextManager.done,
                        style: FontManager.s12w700(color: ColorManager.white),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<List<HelpCategoryModel>> getCategoryText(BuildContext context) async {
    var categoryCubit = BlocProvider.of<CategoriesCubit>(context);
    List<Category> cat = await categoryCubit.getcategoryList();
    textCategory.clear();
    for (var element in cat) {
      textCategory.add(
        HelpCategoryModel(
          id: element.id,
          name: element.translations.firstOrNull?.name ?? "",
        ),
      );
    }
    emit(HomeInitial());
    return textCategory;
  }

  void categoryTextButton(int id) {
    if (id == -1) {
      textCategoryChaice = id;
      listServerProviderByLocationWithFilter = listServerProviderByLocation;
    } else {
      textCategoryChaice = id;
      var b = textCategory.where((element) => element.id == id).toList();
      String s =
          b.firstOrNull?.name ??
              ""; // textCategory.singleWhere((element) => element.id == id).name;
      listServerProviderByLocationWithFilter =
          listServerProviderByLocation
              .where(
                (element) =>
            element.services?.any(
                  (element) => element.categoryName == s,
            ) ??
                false,
          )
              .toList();
    }
    emit(HomeInitial());
  }

  //ServiceProviderCard
  List<Widget> toDoList(TechnicianProfile? serverProvider, {bool? isCard}) {
    List<Widget> list = [];
    for (Service element in serverProvider?.services ?? List.empty()) {
      list.add(TodoWidget(text: element.subcategoryName ?? ""));
    }
    if (isCard ?? false) {
      return list.sublist(
        0,
        (serverProvider?.services?.length ?? 0) > 3
            ? 3
            : serverProvider?.services?.length,
      );
    }
    return list;
  }

  // List<Widget> notesList(TechnicianProfile? serverProvider) {
  //   List<Widget> list = [];
  //   if (serverProvider != null) {
  //     if (serverProvider.features != null) {
  //       for (var element in serverProvider.features!) {
  //         list.add(
  //           NotestWidget(text: element.translations?.firstOrNull?.name ?? ""),
  //         );
  //       }
  //     }
  //   }
  //   return list;
  // }
  List<Widget> notesList(TechnicianProfile? serverProvider) {
    List<Widget> list = [];
    if (serverProvider != null) {
      if (serverProvider.features != null) {
        for (var element in serverProvider.features!) {
          list.add(
            Container(
              height: 23,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: ColorManager.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: ColorManager.lightGrey),
              ),
              child: Text(
                element.translations?.firstOrNull?.name ?? "",
                style: FontManager.s10w400(color: ColorManager.textHint),
              ),
            ),
          );
        }
      }
    }
    return list;
  }


  List<Widget> notesListWithBorder(TechnicianProfile? technician) {
    List<Widget> list = [];
    if (technician != null) {
      for (var element in technician.services ?? []) {
        list.add(
          Container(
            height: 23,
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            decoration: BoxDecoration(
              color: ColorManager.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorManager.lightGrey),
            ),
            child: Text(
              element.subcategoryName,
              style: FontManager.s10w400(color: ColorManager.textHint),
            ),
          ),
        );
      }
    }
    return list;
  }

  void showDetails(int id) => getTo(ServiceProviderScreen(id: id));

  void addRequst(Widget screen, BuildContext context) async {
    progressDialog();
    var b = await BlocProvider.of<AuthCubit>(context).checkToken();
    if (b) {
      getOff(screen);
    } else {
      getOff(LoginScreen(screen: screen));
    }
  }

  void addTofavorite(BuildContext context, int id) async {
    BlocProvider.of<FavoriteCubit>(context).addToFavorite(id);
    emit(ChangeFavorait());
  }

  Future<review.Review?> showAllComment(String? url, int? userId) async {
    return await OrderController().getReview(url, userId);
  }

  Future<List<TechnicianProfile>> getServirProvider(BuildContext context,
      bool byRate,) async {
    BlocProvider.of<FavoriteCubit>(context).getFavorite();
    if (byRate) {
      if (listServerProviderByRate.isNotEmpty) {
        return listServerProviderByRate;
      }
      var res = await ServerProviderController().getServerProvederByRate();
      listServerProviderByRate = res;
      return listServerProviderByRate;
    } else {
      if (listServerProviderByLocation.isNotEmpty) {
        listServerProviderByLocationWithFilter = listServerProviderByLocation;
        return listServerProviderByLocationWithFilter;
      }
      var res = await ServerProviderController().getServerProvederByLocation();
      listServerProviderByLocation = res;
      listServerProviderByLocationWithFilter = res;
      if (textCategoryChaice == -1) {
        listServerProviderByLocationWithFilter = listServerProviderByLocation;
      } else {
        String s =
            textCategory
                .singleWhere((element) => element.id == textCategoryChaice)
                .name;
        listServerProviderByLocationWithFilter =
            listServerProviderByLocation
                .where(
                  (element) =>
              element.services?.any(
                    (element) => element.categoryName == s,
              ) ??
                  false,
            )
                .toList();
      }
      return listServerProviderByLocationWithFilter;
    }
  }

  //BottomBar
//   void bottomBarButton(BuildContext context, int num, bool isServiceProvider) {
//     page = num;
//     switch (num) {
//       case 0:
//         {
//           var storage = GetStorage();
//           if (storage.read('type') == 'technical') {
//             getOffAll(HomeServerProvider());
//           } else {
//             getOffAll(HomeClientScreen());
//           }
//         }
//       case 1:
//         categoriesMoreButton(context);
//       case 2:
//         getTo(OfferClaintScreen());
//       case 3:
//         getTo(FavoriteScreen());
//       case 4:
//         getTo(ProfileScreen());
//     }
//     emit(ChangeButtomBar());
//   }
// }
  void bottomBarButton(BuildContext context, int num, bool isServiceProvider) {
    page = num;
    var storage = GetStorage();
    switch (num) {
      case 0:
        if (storage.read('type') == 'technical') {
          getOffAll(HomeServerProvider());
        } else {
          getOffAll(HomeClientScreen());
        }
        return;

      case 1:
        if (isServiceProvider) {
          BlocProvider.of<HomeCubit>(context).allMessageButtom();
        } else {
          categoriesMoreButton(context);
        }
        return;

      case 2:
        getTo(OfferClaintScreen());
        return;

      case 3:
        getTo(FavoriteScreen());
        return;

      case 4:
        getTo(ProfileScreen());
        return;
    }
    emit(ChangeButtomBar());
  }
}
