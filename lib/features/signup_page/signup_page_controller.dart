import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:parichay/navigation/routes_constant.dart';

class SignUpPageController extends GetxController{
  RxBool isShowPassword =true.obs;
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void toggle()
  {
    isShowPassword.value = !(isShowPassword.value);
  }

  void signUp()
  {
    Get.offAllNamed(RoutesConstant.homePage);
  }

  void navigateToLogin()
  {
    Get.offNamed(RoutesConstant.loginPage);
  }
}