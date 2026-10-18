part of 'diary_attachments_cubit.dart';

@immutable
abstract class DiaryAttachmentsState extends Equatable {
  const DiaryAttachmentsState();

  @override
  List<Object> get props => [];
}

@immutable
class DiaryAttachmentsInitial extends DiaryAttachmentsState {}

@immutable
class DiaryAttachmentsLoading extends DiaryAttachmentsState {}

@immutable
class DiaryAttachmentsAdded extends DiaryAttachmentsState {}

@immutable
class DiaryAttachmentsDeleted extends DiaryAttachmentsState {}

@immutable
class DiaryAttachmentsError extends DiaryAttachmentsState {}
