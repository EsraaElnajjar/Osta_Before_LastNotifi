part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class ChangeButtomBar extends HomeState {}

final class ChangeArea extends HomeState {}

final class ChangeFavorait extends HomeState {}

final class ChangeCategory extends HomeState {}

final class SearchTechnicianLoading extends HomeState {}

final class SearchTechnicianSuccess extends HomeState {
  final List<Order> orders;
  SearchTechnicianSuccess(this.orders);
}

final class SearchTechnicianError extends HomeState {
  final String message;
  SearchTechnicianError(this.message);
}
final class LoadingSearchOrdersState extends HomeState {}

final class SuccessSearchOrdersState extends HomeState {
  final List<Order> orders;

  SuccessSearchOrdersState(this.orders);
}

final class ErrorSearchOrdersState extends HomeState {}

class ChangeBottomNavBar extends HomeState {}

class HomeFilterChanged extends HomeState {}

class HomeLoading extends HomeState {}

class SelectedCategoryChanged extends HomeState {}

class HomeUpdated extends HomeState {}




