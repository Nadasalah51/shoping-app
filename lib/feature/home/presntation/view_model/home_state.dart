part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}

class LoadingHome extends HomeState {}

class ErrorHome extends HomeState {
  ErrorHome(this.error);
  final String error;
}

class SuccessHome extends HomeState {}
