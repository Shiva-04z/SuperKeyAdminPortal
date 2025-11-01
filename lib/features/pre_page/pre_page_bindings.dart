import 'package:get/get.dart';
import 'package:superkeyadmin/features/pre_page/pre_page_controller.dart';

class PrePageBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>PrePageController());
  }

}