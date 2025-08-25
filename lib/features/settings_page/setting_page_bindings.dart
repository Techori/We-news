import 'package:get/get.dart';
import 'package:parichay/features/settings_page/settings_page_controller.dart';

class SettingPageBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>SettingPageController());
  }

}