import 'package:get/get.dart';
import 'package:superkeyadmin/features/users_list_view/user_list_controller.dart';
import 'package:superkeyadmin/features/users_list_view/user_list_view.dart';

class UserListBindings extends Bindings
{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>UserListController());
  }

}