import 'package:get/get.dart';
import 'package:superkeyadmin/features/user_info_view/user_info_controller.dart';

class UserInfoBindings extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>UserInfoController());
  }

}