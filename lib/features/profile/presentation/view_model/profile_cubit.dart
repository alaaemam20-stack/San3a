import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/features/profile/domain/entity/profile_entity.dart';
import 'package:san_aa/features/profile/domain/repo/profile_repository.dart';
import 'package:san_aa/features/profile/presentation/view_model/profile_state.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository repository;

  ProfileEntity? _currentProfile;

  ProfileCubit(this.repository) : super(ProfileInitial());

  Future<void> loadProfile() async {
    emit(ProfileLoading());

    final result = await repository.getProfile();
    if (isClosed) return;

    result.fold((failure) => emit(ProfileError(failure.message)), (profile) {
      _currentProfile = profile;
      emit(ProfileLoaded(profile));
    });
  }

  Future<void> updateProfile({
    required String fullName,
    required String phone,
    required String address,
  }) async {
    final previous = _currentProfile;
    if (previous != null) {
      emit(ProfileLoaded(previous, isSaving: true));
    } else {
      emit(ProfileLoading());
    }

    final result = await repository.updateProfile(
      fullName: fullName,
      phone: phone,
      address: address,
    );
    if (isClosed) return;

    result.fold(
      (failure) {
        emit(ProfileError(failure.message));
        if (previous != null) {
          emit(ProfileLoaded(previous));
        }
      },
      (updated) {
        _currentProfile = updated;
        emit(ProfileUpdated(updated));
        emit(ProfileLoaded(updated));
      },
    );
  }

  Future<void> logout() async {
    final result = await repository.logout();
    if (isClosed) return;

    result.fold(
      (failure) => emit(ProfileError(failure.message)),
      (_) => emit(ProfileLoggedOut()),
    );
  }
}
