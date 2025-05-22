import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/models/categories/categories.dart';
import 'package:osta_app/data/models/categories/categories_controller.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(CategoriesInitial());
  List<Category> categoryList = [];
  List<Subcategory> subCategoryList = [];
  int? catecoryChoise;

  Future<List<Category>> getcategoryList() async {
    if (categoryList.isEmpty) {
      categoryList = await CategoryController().get();
    }
    emit(CategoriesisReady());
    return categoryList;
  }

  void changeCategory(int categoryId) {
    Category category = categoryList.singleWhere(
      (element) => element.id == categoryId,
    );
    for (var element in category.subcategories) {
      subCategoryList.add(element);
    }
    emit(ChangeCategory());
  }

  void clearChoisec() {
    subCategoryList = [];
    catecoryChoise = null;
  }
}
