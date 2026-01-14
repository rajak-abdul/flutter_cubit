import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.system);

  void lightMode() => emit(ThemeMode.light);
  void darkMode() => emit(ThemeMode.dark);
  void systemMode() => emit(ThemeMode.system);

  void toggleTheme() {
    emit(
      state == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark,
    );
  }
}
