import 'package:get/get.dart';
import 'package:superkeyadmin/features/history_page/history_page_controller.dart';

class HistoryPageBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>HistoryController());
  }

}