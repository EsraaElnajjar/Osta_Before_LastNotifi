part of 'governorates_cubit.dart';

@immutable
sealed class GovernoratesState {}

final class GovernoratesInitial extends GovernoratesState {}

final class GovernoratesisReady extends GovernoratesState {}

final class GovernoratesInError extends GovernoratesState {}

final class ChangeGovernorates extends GovernoratesState {}
