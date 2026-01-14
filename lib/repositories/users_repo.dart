import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_cubit_crud/models/users_model.dart';

class UsersRepo {
  // Create Dio once, reuse it
  static final Dio dio = Dio();

  // Fetch list of users
  static Future<List<UserModel>> fetchData() async {
    try {
      final response = await dio.get(
        "https://6957518ff7ea690182d1b4a6.mockapi.io/postlist",
      );

      // fromMap converts ONE JSON object into ONE Dart object
      return (response.data as List)
          .map((i) => UserModel.fromMap(i))
          .toList(); // List of UserModel
    } catch (e) {
      log("GET error: $e");
      return [];
    }
  }

  // Add a new user
  static Future<void> addUser( String title, String imgUrl, String subtitle) async {
    try {
      await dio.post(
        "https://6957518ff7ea690182d1b4a6.mockapi.io/postlist",
        data: {
          "title": title,
          "imgUrl": imgUrl,
          "subtitle": subtitle,
        },
      );
    } catch (e) {
      log("POST error: $e");
    }
  }

  // Update existing user
  static Future<void> updateUser(String id, String title, String imgUrl, String subtitle) async {
    try {
      await dio.put(
        "https://6957518ff7ea690182d1b4a6.mockapi.io/postlist/$id",
        data: {
          "title": title,
          "imgUrl": imgUrl,
          "subtitle": subtitle,
        },
      );
    } catch (e) {
      log("PUT error: $e");
    }
  }

  // Delete user
  static Future<void> deleteUser(String id) async {
    try {
      await dio.delete(
        "https://6957518ff7ea690182d1b4a6.mockapi.io/postlist/$id",
      );
    } catch (e) {
      log("DELETE error: $e");
    }
  }
}
