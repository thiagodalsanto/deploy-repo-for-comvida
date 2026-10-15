import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'sign_up_caregiver_page_action_state.dart';

class SignUpCaregiverPageActionCubit
    extends Cubit<SignUpCaregiverPageActionState> {
  SignUpCaregiverPageActionCubit() : super(SignUpCaregiverPageActionNext());

  void setActionNext() => emit(SignUpCaregiverPageActionNext());
  void setActionSkip() => emit(SignUpCaregiverPageActionSkip());
  void setActionSubmit() => emit(SignUpCaregiverPageActionSubmit());
}
