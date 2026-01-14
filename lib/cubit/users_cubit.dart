import 'package:bloc/bloc.dart';
import 'package:flutter_cubit_crud/models/users_model.dart';
import 'package:flutter_cubit_crud/repositories/users_repo.dart';
import 'package:meta/meta.dart';

part 'users_state.dart';

class UsersCubit extends Cubit<UsersState> {
  UsersCubit() : super(UsersInitial());

  Future<void> fetchData() async {
    emit(LoadingState());

    try {
      final data = await UsersRepo.fetchData();
      emit(SuccessState(users: data));
    } catch (e) {
      emit(ErrorState(message: e.toString()));
    }
  }

  Future<void> postData(String title, String imgUrl, String subtitle) async {
    emit(LoadingState());

    try {
      await UsersRepo.addUser(title, imgUrl, subtitle);
      final updatedData = await UsersRepo.fetchData();
      emit(SuccessState(users: updatedData));
    } catch (e) {
      emit(ErrorState(message: e.toString()));
    }
  }

  Future<void> updateData(
    String id,
    String title,
    String imgUrl,
    String subtitle,
    
  ) async {
    emit(LoadingState());

    try {
      await UsersRepo.updateUser(id,title, imgUrl, subtitle);
      final updatedData = await UsersRepo.fetchData();
      emit(SuccessState(users: updatedData));
    } catch (e) {
      emit(ErrorState(message: e.toString()));
    }
  }

  Future<void> deleteData(String id) async {
    emit(LoadingState());

    try {
      await UsersRepo.deleteUser(id);
      final updatedData = await UsersRepo.fetchData();
      emit(SuccessState(users: updatedData));
    } catch (e) {
      emit(ErrorState(message: e.toString()));
    }
  }

  
  
}
