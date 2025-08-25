import 'package:get/get.dart';
import 'package:parichay/features/wallet_page/wallet_page_controller.dart';

class WalletPageBindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>WalletPageController());
  }

}