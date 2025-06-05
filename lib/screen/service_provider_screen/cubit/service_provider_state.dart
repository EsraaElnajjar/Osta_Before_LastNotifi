part of 'service_provider_cubit.dart';

@immutable
sealed class ServiceProviderState {}

final class ServiceProviderInitial extends ServiceProviderState {}

final class ChangeCategory extends ServiceProviderState {}

final class ChangeArea extends ServiceProviderState {}

final class AddQution extends ServiceProviderState {}

final class ChangeType extends ServiceProviderState {}

final class AddImage extends ServiceProviderState {}

final class AddFeatures extends ServiceProviderState {}

final class ChangeLoction extends ServiceProviderState {}

final class DataReady extends ServiceProviderState {}
