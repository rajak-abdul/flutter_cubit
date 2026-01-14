import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cubit_crud/models/profile_cubit.dart';
import 'package:flutter_cubit_crud/models/profile_state.dart';
import 'package:flutter_cubit_crud/navigation/bottom_nav_page.dart';
import 'package:flutter_cubit_crud/themes/theme_cubit.dart';
import 'package:flutter_cubit_crud/ui/home_page.dart';
import 'package:flutter_cubit_crud/ui/login_page.dart';
import 'package:flutter_cubit_crud/ui/profile_page.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Details"),
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
      ),

      drawer: Drawer(
        backgroundColor: cs.surface,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // 🔹 HEADER
            DrawerHeader(
              decoration: BoxDecoration(color: cs.primary),
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, profile) {
                  return UserAccountsDrawerHeader(
                    currentAccountPictureSize: Size.square(50),
                    decoration: const BoxDecoration(color: Colors.transparent),

                    accountName: Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Text(
                        profile.fullName,
                        style: TextStyle(fontSize: 14, color: cs.onPrimary),
                      ),
                    ),

                    accountEmail: Text(
                      profile.email,
                      style: TextStyle(
                        fontSize: 10,
                        color: cs.onPrimary.withValues(alpha: 0.8),
                      ),
                    ),

                    currentAccountPicture: profile.avatarPath.isEmpty
                        ? CircleAvatar(
                            backgroundColor: cs.surfaceContainerHighest,
                            child: Text(
                              profile.firstName.isNotEmpty
                                  ? profile.firstName[0]
                                  : "?",
                              style: TextStyle(fontSize: 20, color: cs.primary),
                            ),
                          )
                        : CircleAvatar(
                            backgroundColor: cs.surfaceContainerHighest,
                            backgroundImage: FileImage(
                              File(profile.avatarPath),
                            ),
                          ),
                  );
                },
              ),
            ),

            SwitchListTile(
              secondary: Icon(Icons.dark_mode, color: cs.primary),
              title: Text("Dark Mode", style: TextStyle(color: cs.onSurface)),
              value: isDark,
              activeThumbColor: cs.primary,
              inactiveThumbColor: cs.surfaceContainerHighest,
              inactiveTrackColor: cs.onSurface.withValues(alpha: 0.25),
              onChanged: (_) {
                context.read<ThemeCubit>().toggleTheme();
              },
            ),

            divider(context),

            ListTile(
              leading: Icon(
                Icons.login,
                color: cs.onSurface.withValues(alpha: 0.7),
              ),
              title: Text('Login', style: TextStyle(color: cs.onSurface)),
              onTap: () {
                 Navigator.pop(context);
                 MaterialPageRoute(builder: (_) =>  LoginPage());
                 }
            ),

            divider(context),

            ListTile(
              leading: Icon(Icons.home, color: cs.onSurface),
              title: Text('Home Page', style: TextStyle(color: cs.onSurface)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage()),
                );
              },
            ),

            divider(context),

            ListTile(
              leading: Icon(Icons.add_card_outlined, color: cs.secondary),
              title: Text(
                'Add New Data',
                style: TextStyle(color: cs.secondary),
              ),
              onTap: () {
                Navigator.pop(context);
                Future.microtask(() => _showAddDialog(context));
              },
            ),

            divider(context),

            ListTile(
              leading: Icon(Icons.person, color: cs.onSurface),
              title: Text('My Profile', style: TextStyle(color: cs.onSurface)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MyProfilePage()),
                );
              },
            ),

            divider(context),

            ListTile(
              leading: Icon(Icons.navigation, color: cs.onSurface),
              title: Text(
                'Bottom Navigation',
                style: TextStyle(color: cs.onSurface),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => BottomNavPage()),
                );
              },
            ),

            divider(context),

            AboutListTile(
              icon: Icon(Icons.info_outline, color: cs.onSurface),
              applicationName: 'Flutter Cubit CRUD',
              applicationVersion: '1.0.0',
              applicationLegalese: '© 2026 Flutter App',
            ),

            divider(context),

            ListTile(
              leading: Icon(Icons.logout, color: cs.error),
              title: Text('Logout', style: TextStyle(color: cs.error)),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Your account logged out successfully"),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget divider(BuildContext context) => Divider(
    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.12),
    thickness: 1,
  );

  void _showAddDialog(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final titleController = TextEditingController();
    final imgController = TextEditingController();
    final subtitleController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: cs.surfaceContainerHighest,
        title: Text("Add New Data", style: TextStyle(color: cs.onSurface)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: imgController,
              decoration: const InputDecoration(labelText: "Image URL"),
            ),
            TextField(
              controller: subtitleController,
              decoration: const InputDecoration(labelText: "Subtitle"),
            ),
          ],
        ),
        actions: [
          OutlinedButton(
            style: OutlinedButton.styleFrom(foregroundColor: cs.secondary),
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(foregroundColor: cs.primary),
            onPressed: () {},
            child: const Text("Submit"),
          ),
        ],
      ),
    );
  }
}
