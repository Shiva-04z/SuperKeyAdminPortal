import 'package:get/get.dart';
import 'package:superkeyadmin/features/admin_dashboard/admin_dashboard_controller.dart';

class AdminDashboardBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>AdminDashboardController());
  }

}