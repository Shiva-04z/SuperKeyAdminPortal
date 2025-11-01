import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:superkeyadmin/features/register_user/register_user_service.dart';
import 'package:flutter/material.dart';

class RegisterPageController extends GetxController{
TextEditingController nameController = TextEditingController();
TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();
TextEditingController confirmPasswordController = TextEditingController();
TextEditingController phoneController = TextEditingController();
TextEditingController shopNameController = TextEditingController();
final RxBool isStarted =false.obs;



Future<void> register()
async {
  isStarted.value =true;
  Get.defaultDialog(
    title: "",
    contentPadding: EdgeInsets.zero,
    titlePadding:  EdgeInsets.zero,
    backgroundColor: Colors.transparent,
    content: Container(
      width: 400,
      height: 500,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.deepPurple[600]!,
            Colors.purple[500]!,
            Colors.blue[700]!,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 3,
          ),
          SizedBox(height: 20),
          Text(
            "Registering...",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Please wait while we process your request",
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    )
  );
  RegisterService service = RegisterService();
  if(shopNameController.text.isNotEmpty)
    {await service.registerRetailer(nameController.text,emailController.text, passwordController.text,phoneController.text,shopNameController.text);
    }
  else {
    await service.register(
        nameController.text, emailController.text, passwordController.text);
  }
isStarted.value =false;
}
}