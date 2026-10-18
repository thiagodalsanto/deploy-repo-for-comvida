import 'dart:developer';

import 'package:bable2_data_api/bable2_data_api.dart';
import 'package:bable2_data_repository/bable2_data_repository.dart';
import 'package:bable2_tracking_app/features/user_profile/enums/enums.dart';
import 'package:bable2_tracking_app/features/user_profile/models/models.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'user_profile_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit({
    required this.bable2Repository,
  })  : userProfileFields = UserProfileFields(),
        super(UserProfileInitial());

  final Bable2Repository bable2Repository;
  final UserProfileFields userProfileFields;

  UserProfile? _userProfile;

  Future<void> fetchData() async {
    emit(const UserProfileLoading());

    try {
      _userProfile = await bable2Repository.users!.getUserProfile();
    } catch (e) {
      log(e.toString());

      return emit(const UserProfileError());
    }

    emit(
      UserProfileReady(userProfile: _userProfile),
    );
  }

  Future<void> submitForm() async {
    emit(const UserProfileSubmitting());

    try {
      UserProfileSurvivor? userProfileSurvivor;
      if (_userProfile?.type == UserType.survivor) {
        userProfileSurvivor = UserProfileSurvivor(
          ageGroup: userProfileFields.survivorAgeGroup,
          gender: userProfileFields.survivorGender,
          lastStroke: userProfileFields.survivorLastStroke,
          moreThanOneStroke: userProfileFields.survivorMoreThanOneStroke == null
              ? null
              : userProfileFields.survivorMoreThanOneStroke ==
                  SurvivorMoreThanOneStroke.yes,
          autonomyLevel: userProfileFields.survivorAutonomyLevel,
        );
      }
      final updateUserProfile = UpdateUserProfile(
        email: userProfileFields.email!,
        acceptedMarketing: userProfileFields.acceptedMarketing!,
        name: userProfileFields.name!,
        survivor: userProfileSurvivor,
      );
      _userProfile =
          await bable2Repository.users!.updateUserProfile(updateUserProfile);

      emit(
        UserProfileSuccess(userProfile: _userProfile),
      );
    } on UserEmailConflictException {
      emit(const UserProfileEmailConflict());
    } catch (e) {
      log(e.toString());

      emit(const UserProfileError());
    }
  }
}
