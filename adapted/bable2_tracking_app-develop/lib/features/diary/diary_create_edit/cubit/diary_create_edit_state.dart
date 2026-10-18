part of 'diary_create_edit_cubit.dart';

@immutable
abstract class DiaryCreateEditState extends Equatable {
  const DiaryCreateEditState({
    this.isNewEntry = true,
    this.diaryEntry,
  });

  final bool isNewEntry;
  final DiaryEntry? diaryEntry;

  @override
  List<Object?> get props => [isNewEntry, diaryEntry];
}

@immutable
class DiaryCreateEditInitial extends DiaryCreateEditState {}

@immutable
class DiaryCreateEditLoading extends DiaryCreateEditState {
  const DiaryCreateEditLoading({
    super.isNewEntry,
    super.diaryEntry,
  });
}

@immutable
class DiaryCreateEditReady extends DiaryCreateEditState {
  const DiaryCreateEditReady({
    super.isNewEntry,
    super.diaryEntry,
  });
}

@immutable
class DiaryCreateEditSubmitting extends DiaryCreateEditState {
  const DiaryCreateEditSubmitting({
    super.isNewEntry,
    super.diaryEntry,
  });
}

@immutable
class DiaryCreateEditSuccess extends DiaryCreateEditState {
  const DiaryCreateEditSuccess({
    super.isNewEntry,
    super.diaryEntry,
  });
}

@immutable
class DiaryCreateEditError extends DiaryCreateEditState {
  const DiaryCreateEditError({
    super.isNewEntry,
    super.diaryEntry,
  });
}
