import 'package:get/get.dart';
import 'package:superkeyadmin/features/register_user/register_user_controller.dart';

class RegisterPageBindings extends Bindings
{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>RegisterPageController());
  }

}