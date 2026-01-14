import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cubit_crud/cubit/users_cubit.dart';
import 'package:flutter_cubit_crud/models/profile_cubit.dart';
import 'package:flutter_cubit_crud/navigation/drawer.dart';
import 'package:flutter_cubit_crud/themes/theme_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => UsersCubit()..fetchData()),
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => ProfileCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,

            theme: ThemeData(
              useMaterial3: true,
              colorScheme:
                  ColorScheme.fromSeed(
                    seedColor: const Color(0xFF1565C0),
                    brightness: Brightness.light,
                  ).copyWith(
                    primary: const Color(0xFF1565C0),
                    secondary: const Color(0xFF00897B),

                    surface: const Color(0xFFFFFFFF),
                    surfaceContainerHighest: const Color(0xFFF2F4F7),

                    error: const Color(0xFFD32F2F),
                  ),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,

              colorScheme: const ColorScheme.dark(
                primary: Color.fromARGB(255, 160, 201, 235), // Blue 300
                secondary: Color.fromARGB(255, 95, 214, 202), // Teal 300

                surface: Color.fromARGB(255, 61, 61, 61),
                surfaceContainerHighest: Color.fromARGB(255, 122, 128, 131),

                onPrimary: Color.fromARGB(255, 0, 14, 34),
                onSecondary: Color(0xFF004D40),
                onSurface: Color(0xFFE0E0E0),
                error: Color(0xFFEF5350),
                onError: Color(0xFFB71C1C),
              ),

              scaffoldBackgroundColor: const Color(0xFF121212),

              drawerTheme: const DrawerThemeData(
                backgroundColor: Color(0xFF1E1E1E),
              ),
            ),

            themeMode: themeMode,

            home: HomeDrawer(),
          );
        },
      ),
    );
  }
}
