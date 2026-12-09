import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/features/home/domain/repo/home_repository.dart';
import 'package:san_aa/features/home/presentation/view_model/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repository;

  HomeCubit(this.repository) : super(HomeInitial());

  Future<void> loadHomeData() async {
    emit(HomeLoading());

    final result = await repository.getHomeData();
    if (isClosed) return;

    result.fold(
      (failure) => emit(HomeError(failure.message)),
      (bundle) => emit(
        HomeLoaded(
          categories: bundle.categories,
          offers: bundle.offers,
          workers: bundle.workers,
          userName: bundle.userName,
        ),
      ),
    );
  }
}
