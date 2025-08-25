import 'package:get/get.dart';
import 'package:parichay/features/earnings_page/earning_page_controller.dart';

class EarningPageBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>EarningPageController());
  }

}