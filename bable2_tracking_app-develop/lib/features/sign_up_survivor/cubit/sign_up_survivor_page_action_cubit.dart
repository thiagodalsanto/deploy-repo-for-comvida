import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'sign_up_survivor_page_action_state.dart';

class SignUpSurvivorPageActionCubit
    extends Cubit<SignUpSurvivorPageActionState> {
  SignUpSurvivorPageActionCubit() : super(SignUpSurvivorPageActionNext());

  void setActionNext() => emit(SignUpSurvivorPageActionNext());
  void setActionSkip() => emit(SignUpSurvivorPageActionSkip());
  void setActionSubmit() => emit(SignUpSurvivorPageActionSubmit());
}
