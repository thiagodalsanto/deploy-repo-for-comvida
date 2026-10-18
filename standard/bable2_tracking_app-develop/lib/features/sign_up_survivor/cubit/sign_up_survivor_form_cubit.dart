import 'package:bable2_auth_api/bable2_auth_api.dart';
import 'package:bable2_auth_repository/bable2_auth_repository.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/enums/survivor_more_than_one_stroke.dart';
import 'package:bable2_tracking_app/features/sign_up_survivor/models/sign_up_survivor_fields.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'sign_up_survivor_form_state.dart';

class SignUpSurvivorFormCubit extends Cubit<SignUpSurvivorFormState> {
  SignUpSurvivorFormCubit({
    required this.authRepository,
  })  : fields = SignUpSurvivorFields(),
        super(SignUpSurvivorFormInitial());

  final Bable2AuthRepository authRepository;
  final SignUpSurvivorFields fields;

  Future<void> submitForm() async {
    emit(SignUpSurvivorFormLoading());

    try {
      await authRepository.survivorSignUp(
        AuthSurvivorSignUp(
          email: fields.email!,
          password: fields.password!,
          acceptedMarketing: fields.marketing ?? false,
          name: fields.name!,
          ageGroup: fields.ageGroup,
          gender: fields.gender,
          lastStroke: fields.lastStroke,
          moreThanOneStroke: fields.moreThanOneStroke == null
              ? null
              : fields.moreThanOneStroke == SurvivorMoreThanOneStroke.yes,
          autonomyLevel: fields.autonomyLevel,
          // difficulties: fields.difficulties,
          // otherDifficulty: fields.otherDifficulty,
        ),
      );

      emit(SignUpSurvivorFormSuccess());
    } on AuthEmailConflictException {
      emit(SignUpSurvivorFormEmailConflict());
    } catch (e) {
      emit(SignUpSurvivorFormFailed());
    }
  }
}
