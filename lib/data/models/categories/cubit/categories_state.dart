part of 'categories_cubit.dart';

@immutable
sealed class CategoriesState {}

final class CategoriesInitial extends CategoriesState {}

final class CategoriesGet extends CategoriesState {}

final class CategoriesisReady extends CategoriesState {}

final class CategoriesInError extends CategoriesState {}

final class ChangeCategory extends CategoriesState {}
