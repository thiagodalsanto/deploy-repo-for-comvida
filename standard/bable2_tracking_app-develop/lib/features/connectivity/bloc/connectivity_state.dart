part of 'connectivity_bloc.dart';

@immutable
abstract class ConnectivityState extends Equatable {
  const ConnectivityState();

  @override
  List<Object> get props => [];
}

@immutable
class ConnectivityInitial extends ConnectivityState {}

@immutable
class ConnectivityOffline extends ConnectivityState {}

@immutable
class ConnectivityOnline extends ConnectivityState {}
