part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}

class GetAllStudentLoadingState extends HomeState {}
class GetAllStudentSuccessState extends HomeState {}
class GetAllStudentErrorState extends HomeState
{
  final String error;

  GetAllStudentErrorState(this.error);
}
