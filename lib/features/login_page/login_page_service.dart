import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:superkeyadmin/core/api_service.dart';
import 'package:http/http.dart' as http;
import 'package:superkeyadmin/models/user_entity.dart';
import 'package:superkeyadmin/navigation/routes_constant.dart';
import 'dart:convert';
import 'package:flutter/material.dart';

import '../../core/globals_variables.dart' as glbv;


class LoginPageService extends ApiService {
  static Future<void>  login(String email, String password, String role) async {
    final String apiUrl = "${ApiService.baseUrl}/login";

    // Construct username as "role-email"
    final String username = "$role-$email";

    // Encode Basic Auth credentials
    String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';
    SharedPreferences preferences =await SharedPreferences.getInstance();
    preferences.setString("basicAuthToken",basicAuth);

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          "Authorization": basicAuth,
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        glbv.userEntity = UserEntity.fromJson(jsonDecode(response.body));
        Get.offAllNamed(RoutesConstant.adminDashboard);
      } else {
        print("❌ Login failed: ${response.statusCode}");
        Get.snackbar("Error", "Enterd Credentials are Wrong",backgroundColor: Colors.red,duration: Duration(seconds: 2));

      }
    } catch (e) {
      print("⚠️ Error during login: $e");
    }
  }
}
