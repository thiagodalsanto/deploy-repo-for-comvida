part of 'user_profile_cubit.dart';

@immutable
abstract class UserProfileState extends Equatable {
  const UserProfileState({
    this.userProfile,
  });

  final UserProfile? userProfile;

  @override
  List<Object?> get props => [userProfile];
}

@immutable
class UserProfileInitial extends UserProfileState {}

@immutable
class UserProfileLoading extends UserProfileState {
  const UserProfileLoading({
    super.userProfile,
  });
}

@immutable
class UserProfileReady extends UserProfileState {
  const UserProfileReady({
    super.userProfile,
  });
}

@immutable
class UserProfileSubmitting extends UserProfileState {
  const UserProfileSubmitting({
    super.userProfile,
  });
}

@immutable
class UserProfileSuccess extends UserProfileState {
  const UserProfileSuccess({
    super.userProfile,
  });
}

@immutable
class UserProfileEmailConflict extends UserProfileState {
  const UserProfileEmailConflict({
    super.userProfile,
  });
}

@immutable
class UserProfileError extends UserProfileState {
  const UserProfileError({
    super.userProfile,
  });
}
