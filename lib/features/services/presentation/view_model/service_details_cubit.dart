import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/features/services/domain/repo/services_repository.dart';
import 'package:san_aa/features/services/presentation/view_model/service_details_state.dart';

@injectable
class ServiceDetailsCubit extends Cubit<ServiceDetailsState> {
  final ServicesRepository repository;

  ServiceDetailsCubit(this.repository) : super(ServiceDetailsInitial());

  Future<void> loadServiceDetails(int categoryId) async {
    emit(ServiceDetailsLoading());

    final result = await repository.getServiceDetails(categoryId);
    if (isClosed) return;

    result.fold(
      (failure) => emit(ServiceDetailsError(failure.message)),
      (bundle) => emit(
        ServiceDetailsLoaded(
          service: bundle.service,
          topWorkers: bundle.topWorkers,
        ),
      ),
    );
  }
}
