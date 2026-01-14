// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'users_cubit.dart';

@immutable
sealed class UsersState {}

final class UsersInitial extends UsersState {}

class LoadingState extends UsersState {}

// ignore: must_be_immutable
class SuccessState extends UsersState {
  List<UserModel> users;
  SuccessState({
    required this.users,});
}

class ErrorState extends UsersState {
  final String message;

  ErrorState({required this.message});
}
