part of 'diary_details_cubit.dart';

@immutable
abstract class DiaryDetailsState extends Equatable {
  const DiaryDetailsState({
    this.data,
  });

  final DiaryEntry? data;

  @override
  List<Object?> get props => [data];
}

@immutable
class DiaryDetailsInitial extends DiaryDetailsState {}

@immutable
class DiaryDetailsLoading extends DiaryDetailsState {}

@immutable
class DiaryDetailsLoaded extends DiaryDetailsState {
  const DiaryDetailsLoaded({required super.data});
}

@immutable
class DiaryDetailsError extends DiaryDetailsState {}
