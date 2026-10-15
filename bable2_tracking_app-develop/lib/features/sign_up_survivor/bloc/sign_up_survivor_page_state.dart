part of 'sign_up_survivor_page_bloc.dart';

@immutable
abstract class SignUpSurvivorPageState extends Equatable {
  const SignUpSurvivorPageState({
    required this.pageIndex,
    required this.pageSize,
  });

  final int pageIndex;
  final int pageSize;

  @override
  List<Object?> get props => [pageIndex, pageSize];
}

@immutable
class SignUpSurvivorPageInitial extends SignUpSurvivorPageState {
  const SignUpSurvivorPageInitial({
    required super.pageIndex,
    required super.pageSize,
  });
}

@immutable
class SignUpSurvivorPageChanged extends SignUpSurvivorPageState {
  const SignUpSurvivorPageChanged({
    required super.pageIndex,
    required super.pageSize,
  });
}

@immutable
class SignUpSurvivorPageNoPrevious extends SignUpSurvivorPageState {
  const SignUpSurvivorPageNoPrevious({
    required super.pageIndex,
    required super.pageSize,
  });
}

@immutable
class SignUpSurvivorPageNoNext extends SignUpSurvivorPageState {
  const SignUpSurvivorPageNoNext({
    required super.pageIndex,
    required super.pageSize,
  });
}

@immutable
class SignUpSurvivorPageLast extends SignUpSurvivorPageState {
  const SignUpSurvivorPageLast({
    required super.pageIndex,
    required super.pageSize,
  });
}
