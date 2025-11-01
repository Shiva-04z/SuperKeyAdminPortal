import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../../core/globals_variables.dart' as glbv;
import '../../core/api_service.dart';


class UserApiService {
  static Future<String>  changePassword(String userName, String password) async
  {
    final apiEndpoint = ApiService.baseUrl + "/user/updatePassword";
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String basicAuthToken = preferences.getString("basicAuthToken") ?? "";
    Map<String, dynamic> body = {
      "username": userName,
      "userPass": password
    };
    if (basicAuthToken.isEmpty) {
      Get.snackbar("Session Expired", "Please Login Again");

      return "Session Expired";
    }
    else {
      final response = await http.post(Uri.parse(apiEndpoint),
          headers: {
            "Authorization": basicAuthToken,
            "Content-Type": "application/json",
          },
          body: jsonEncode(body)

      );


      if (response.statusCode == 200 || response.statusCode == 201) {
        return "Password updated Successfully";
      }
      else {
        return "Something Went Wrong";
      }
    }
  }}