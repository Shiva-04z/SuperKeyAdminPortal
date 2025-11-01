import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:superkeyadmin/navigation/routes_constant.dart';
import 'package:superkeyadmin/core/globals_variables.dart' as glbv;


class PrePageController extends GetxController{

  String head  ="Choose Your Role";


  navigateToLogin(String role) {
    glbv.roleSelected.value = role;

    Get.toNamed(RoutesConstant.loginPage);

  }


}