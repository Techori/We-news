import 'package:get/get.dart';
import 'package:parichay/navigation/routes_constant.dart';

class SplashScreenController extends GetxController{
  String title = "WeNews";

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    navigate();
  }

  void navigate()async
  {
    await Future.delayed(Duration(seconds: 3,microseconds: 500));
    Get.offNamed(RoutesConstant.loginPage);
  }
}