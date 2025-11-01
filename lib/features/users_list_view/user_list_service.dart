import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:superkeyadmin/core/api_service.dart';
import 'package:superkeyadmin/models/transaction_entity.dart';
import 'package:superkeyadmin/models/user_entity.dart';
import 'package:http/http.dart' as http;
import 'package:superkeyadmin/core/globals_variables.dart' as glbv;
import 'package:flutter/material.dart';

import '../../navigation/routes_constant.dart';

class UserListService
{




  static Future<List<UserEntity>> getList(String userName) async {
    String apiUrl = ApiService.baseUrl + "/user/children?User=${userName}";
    List<UserEntity> userEntity = <UserEntity>[];

    SharedPreferences preferences = await SharedPreferences.getInstance();
    String basicAuthToken = preferences.getString("basicAuthToken") ?? "";

    if(basicAuthToken.isEmpty) {
      Get.snackbar("Session Expired", "Please Login Again", backgroundColor: Colors.red);
      return userEntity;
    } else {
      try {
        final response = await http.get(
          Uri.parse(apiUrl),
          headers: {
            "Authorization": basicAuthToken,
            "Content-Type": "application/json",
          },
        );

        if(response.statusCode == 200) {
          // Parse the JSON response and convert to UserEntity objects
          List<dynamic> jsonList = jsonDecode(response.body);
          userEntity = jsonList.map((json) => UserEntity.fromJson(json)).toList();
          return userEntity;
        } else {
          // Handle non-200 status codes
          Get.snackbar("Error", "Failed to fetch data: ${response.statusCode}");
          return userEntity;
        }
      } catch (e) {
        // Handle network errors
        Get.snackbar("Error", "Network error: $e");
        return userEntity;
      }
    }
  }



   static Future<bool> transferKeys(String sendTo,int amount, String comment) async{

    final String apiUrl = "${ApiService.baseUrl}/user/transfer";
    SharedPreferences preferences =  await SharedPreferences.getInstance();
    String basicAuth = preferences.getString("basicAuthToken")?? "";
    Map<String,dynamic> body ={
      "amount":amount,
      "sendBy":"${glbv.userEntity.userRole}-${glbv.userEntity.userEmail}",
      "sendTo": sendTo,
      "comment": comment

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
      body.addAll({"dateTime": DateTime.now().toIso8601String()});
      glbv.userEntity.transactionTransactionEntity.insert(0,TransactionEntity.fromJson(body));
      glbv.userEntity.totalKeys = glbv.userEntity.totalKeys-amount;
     return true;
    }
    else
      {
        Get.snackbar("Network Error", "Try Again Later",backgroundColor: Colors.red,duration: Duration(seconds: 2));
        return false;
      }
  }



}
