part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class ChangeButtomBar extends HomeState {}

final class ChangeArea extends HomeState {}

final class ChangeFavorait extends HomeState {}

final class ChangeCategory extends HomeState {}
