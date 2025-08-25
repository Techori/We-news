import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:parichay/navigation/routes_constant.dart';

class LoginPageController extends GetxController{
RxBool isShowPassword =true.obs;
TextEditingController phoneController = TextEditingController();
TextEditingController passwordController = TextEditingController();

void toggle()
{
  isShowPassword.value = !(isShowPassword.value);
}

void login()
{
  Get.offAllNamed(RoutesConstant.walletPage);
}

void forgotPassword()
{

}

void navigateToSignUp()
{
  Get.offNamed(RoutesConstant.signUpPage);
}
}