part of 'offer_cubit.dart';

@immutable
sealed class OfferState {}

final class OfferInitial extends OfferState {}

final class OfferChangeFilter extends OfferState {}

final class AddImage extends OfferState {}

//class OrderSuccess extends OfferState {}
class RatingChangedState extends OfferState {}







