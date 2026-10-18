part of 'connectivity_bloc.dart';

@immutable
abstract class ConnectivityEvent extends Equatable {
  const ConnectivityEvent();

  @override
  List<Object> get props => [];
}

@immutable
class ConnectivityCheckRequested extends ConnectivityEvent {}

@immutable
class _ConnectivityOffline extends ConnectivityEvent {}

@immutable
class _ConnectivityOnline extends ConnectivityEvent {}
