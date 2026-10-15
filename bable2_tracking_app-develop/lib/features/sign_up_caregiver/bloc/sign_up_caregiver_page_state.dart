part of 'sign_up_caregiver_page_bloc.dart';

@immutable
abstract class SignUpCaregiverPageState extends Equatable {
  const SignUpCaregiverPageState({
    required this.pageIndex,
    required this.pageSize,
  });

  final int pageIndex;
  final int pageSize;

  @override
  List<Object?> get props => [pageIndex, pageSize];
}

@immutable
class SignUpCaregiverPageInitial extends SignUpCaregiverPageState {
  const SignUpCaregiverPageInitial({
    required super.pageIndex,
    required super.pageSize,
  });
}

@immutable
class SignUpCaregiverPageChanged extends SignUpCaregiverPageState {
  const SignUpCaregiverPageChanged({
    required super.pageIndex,
    required super.pageSize,
  });
}

@immutable
class SignUpCaregiverPageNoPrevious extends SignUpCaregiverPageState {
  const SignUpCaregiverPageNoPrevious({
    required super.pageIndex,
    required super.pageSize,
  });
}

@immutable
class SignUpCaregiverPageNoNext extends SignUpCaregiverPageState {
  const SignUpCaregiverPageNoNext({
    required super.pageIndex,
    required super.pageSize,
  });
}

@immutable
class SignUpCaregiverPageLast extends SignUpCaregiverPageState {
  const SignUpCaregiverPageLast({
    required super.pageIndex,
    required super.pageSize,
  });
}
