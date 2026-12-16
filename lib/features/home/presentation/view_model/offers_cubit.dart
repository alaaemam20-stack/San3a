import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/core/failure/error_handler.dart';
import 'package:san_aa/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:san_aa/features/home/presentation/view_model/offers_state.dart';

@injectable
class OffersCubit extends Cubit<OffersState> {
  final HomeRemoteDataSource remoteDataSource;

  OffersCubit(this.remoteDataSource) : super(OffersInitial());

  Future<void> loadOffers() async {
    emit(OffersLoading());

    try {
      final offers = await remoteDataSource.getOffers();
      if (isClosed) return;
      emit(OffersLoaded(offers));
    } catch (e) {
      if (isClosed) return;
      emit(OffersError(ErrorHandler.handle(e).message));
    }
  }
}
