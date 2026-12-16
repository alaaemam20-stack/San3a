import 'package:san_aa/features/home/domain/entity/offer_entity.dart';

abstract class OffersState {}

class OffersInitial extends OffersState {}

class OffersLoading extends OffersState {}

class OffersLoaded extends OffersState {
  final List<OfferEntity> offers;

  OffersLoaded(this.offers);
}

class OffersError extends OffersState {
  final String message;

  OffersError(this.message);
}
