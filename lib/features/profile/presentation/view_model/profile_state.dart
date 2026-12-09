import 'package:san_aa/features/profile/domain/entity/profile_entity.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final ProfileEntity profile;
  final bool isSaving;

  ProfileLoaded(this.profile, {this.isSaving = false});
}

class ProfileUpdated extends ProfileState {
  final ProfileEntity profile;

  ProfileUpdated(this.profile);
}

class ProfileLoggedOut extends ProfileState {}

class ProfileError extends ProfileState {
  final String message;

  ProfileError(this.message);
}
