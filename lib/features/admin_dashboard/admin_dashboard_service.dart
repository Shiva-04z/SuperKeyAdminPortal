import 'dart:convert';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:superkeyadmin/core/api_service.dart';
import 'package:superkeyadmin/navigation/routes_constant.dart';
import 'package:http/http.dart' as http;

import '../../core/globals_variables.dart' as glbv;
import '../../models/user_entity.dart';
import '../users_list_view/user_list_service.dart';

class AdminDashboardService extends ApiService{


  static Future<UserEntity> load()
  async {
    if(glbv.userEntity.userName=="userName") {
      final String apiUrl = "${ApiService.baseUrl}/login";
      SharedPreferences preferences = await SharedPreferences.getInstance();
      String basicAuth = preferences.getString("basicAuthToken") ?? "";

      if (basicAuth.isEmpty) {
        Get.snackbar("Session Expired", "Please Login Again");
        Get.offAllNamed(RoutesConstant.loginPage);
        return glbv.userEntity;
      }

      try {
        final response = await http.get(
          Uri.parse(apiUrl),
          headers: {
            "Authorization": basicAuth,
            "Content-Type": "application/json",
          },
        );

        if (response.statusCode == 200) {
          print("✅ Login successful");

          glbv.userEntity = UserEntity.fromJson(jsonDecode(response.body));
          glbv.cachedTransaction = glbv.userEntity.transactionTransactionEntity;
          glbv.cachedUsers =  await UserListService.getList(glbv.userEntity.userRole+"-"+glbv.userEntity.userEmail);
          return glbv.userEntity;
        }
        return glbv.userEntity;
      }
      catch (e) {
        Get.snackbar("Network Error", "Try again Later");
        return glbv.userEntity;
      }
    }
    return glbv.userEntity;
}

  static void generateKey(int amount, {required String comment}) async{

    final String apiUrl = "${ApiService.baseUrl}/user/generate";
    SharedPreferences preferences =  await SharedPreferences.getInstance();
    String basicAuth = preferences.getString("basicAuthToken")?? "";
    Map<String,dynamic> body ={
      "amount":amount,
      "sendBy":"${glbv.userEntity.userRole}-${glbv.userEntity.userEmail}"
      
    };

    if(basicAuth.isEmpty)
    {
      Get.snackbar("Session Expired","Please Login Again");
      Get.offAllNamed(RoutesConstant.loginPage);
    }
    final response = await http.post(Uri.parse(apiUrl),body: jsonEncode(body), headers: {
    "Authorization": basicAuth,
    "Content-Type": "application/json",
    }, );
    if(response.statusCode==200)
      {
        Get.snackbar("Successfully Generated", "Added $amount of keys",backgroundColor: Colors.green,duration: Duration(seconds: 2));
      }
  }}