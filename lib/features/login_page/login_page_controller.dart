import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:superkeyadmin/features/login_page/login_page_service.dart';

import '../../core/globals_variables.dart' as glbv;
import '../users_list_view/user_list_service.dart';

class LoginPageController extends GetxController with GetSingleTickerProviderStateMixin {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // Reactive variables for validation
  RxString emailError = ''.obs;
  RxString passwordError = ''.obs;
  RxBool isFormValid = false.obs;
  RxBool isLoading = false.obs;
  late TabController tabController;
  RxString role= "".obs;


  RxBool isObscureText =false.obs;
  RxBool rememberMe = false.obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 3, vsync: this);
    // Load remembered credentials if any
    _loadRememberedCredentials();

    // Listen to text changes for real-time validation
    emailController.addListener(_onEmailChanged);
    passwordController.addListener(_onPasswordChanged);
  }

  Future<void> _loadRememberedCredentials() async {
    // TODO: Load saved credentials from shared preferences
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String savedEmail = prefs.getString("email")?? "";
    String savedPassword = prefs.getString("password")?? "";
    if(savedEmail.isNotEmpty && savedPassword.isNotEmpty) {
      emailController.text = savedEmail;
      passwordController.text = savedPassword;
      rememberMe.value = true;
    }
  }

  void _onEmailChanged() {
    validateEmail(emailController.text);
    checkFormValidity();
  }

  void _onPasswordChanged() {
    validatePassword(passwordController.text);
    checkFormValidity();
  }

  void validateEmail(String email) {
    if (email.isEmpty) {
      emailError.value = "Email is required";
    } else if (!email.contains('@')) {
      emailError.value = "Please enter a valid email address";
    } else {
      emailError.value = "";
    }
  }

  void validatePassword(String password) {
    if (password.isEmpty) {
      passwordError.value = "Password is required";
    } else if (password.length < 6) {
      passwordError.value = "Password must be at least 6 characters";
    } else {
      passwordError.value = "";
    }
  }

  void checkFormValidity() {
    final emailValid = emailController.text.isNotEmpty &&
        emailController.text.contains('@') &&
        emailError.value.isEmpty;

    final passwordValid = passwordController.text.isNotEmpty &&
        passwordController.text.length >= 6 &&
        passwordError.value.isEmpty;

    isFormValid.value = emailValid && passwordValid;
  }



  Future<void> login()
  async {

    if(tabController.index==0)
      {
        glbv.roleSelected.value = "Admin";
        role.value = "admin";
      }
    else if(tabController.index==1)
      {
        glbv.roleSelected.value = "Super Distributor";
        role.value = "superdistributor";
      }
    else
    {
      glbv.roleSelected.value = "Distributor";
      role.value = "distributor";
    }
    if(rememberMe.value)
    {
      _saveCredentials();
    }
    print("Watch Here");
    isLoading.value=true;
      await LoginPageService.login(emailController.text, passwordController.text,role.value );
    isLoading.value=false;
      glbv.cachedTransaction = glbv.userEntity.transactionTransactionEntity;
      glbv.cachedUsers =  await UserListService.getList(glbv.userEntity.userRole+"-"+glbv.userEntity.userEmail);
  }


  Future<void> _saveCredentials() async {
    // TODO: Save credentials to shared preferences
    await SharedPreferences.getInstance().then((prefs) {
      prefs.setString('email', emailController.text);
      prefs.setString('password', passwordController.text);
    });
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}