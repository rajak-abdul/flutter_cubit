import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cubit_crud/models/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit()
    : super(
        ProfileState(
          firstName: "Abdul",
          lastName: "Rajak",
          email: "rajakabdul736@gmail.com",
          address: "",
          phoneNumber:"995248351",
          avatarPath: "",
        ),
      );
  void updateProfile(String firstName,String lastName, String email, String address,String phoneNumber) {
    emit(state.copyWith(firstName: firstName, lastName: lastName, email: email,address: address,phoneNumber:phoneNumber));
  }

  void updateAvatar(String path) {
    emit(state.copyWith(avatarPath: path));
  }

  void updateEmail(String email) {
    emit(state.copyWith(email: email));
  }

  void updateAddress(String address) {
    emit(state.copyWith(address: address));
  }
  

 
}
