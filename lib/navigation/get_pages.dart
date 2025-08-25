import 'package:get/get.dart';
import 'package:parichay/features/earnings_page/earning_page_bindings.dart';
import 'package:parichay/features/earnings_page/earning_page_view.dart';
import 'package:parichay/features/home_page/home_page_bindings.dart';
import 'package:parichay/features/home_page/home_page_view.dart';
import 'package:parichay/features/login_page/login_page_bindings.dart';
import 'package:parichay/features/login_page/login_page_view.dart';
import 'package:parichay/features/settings_page/setting_page_bindings.dart';
import 'package:parichay/features/settings_page/setting_page_view.dart';
import 'package:parichay/features/signup_page/signup_page_bindings.dart';
import 'package:parichay/features/signup_page/signup_page_view.dart';
import 'package:parichay/features/splash_page/splash_screen_bindings.dart';
import 'package:parichay/features/splash_page/splash_screen_view.dart';
import 'package:parichay/features/wallet_page/wallet_page_bindings.dart';
import 'package:parichay/features/wallet_page/wallet_page_view.dart';
import 'package:parichay/features/withdrawal_page/withdrawal_page_bindings.dart';
import 'package:parichay/features/withdrawal_page/withdrawal_page_view.dart';
import 'package:parichay/navigation/routes_constant.dart';

List<GetPage> getPages = [
  GetPage(
    name: RoutesConstant.splashPage,
    page: () => SplashScreenView(),
    binding: SplashScreenBindings(),
  ),
  GetPage(
    name: RoutesConstant.loginPage,
    page: () => LoginPageView(),
    binding: LoginPageBindings(),
  ),
  GetPage(
    name: RoutesConstant.homePage,
    page: () => HomePageView(),
    binding: HomePageBindings(),
  ),
  GetPage(
    name: RoutesConstant.signUpPage,
    page: () => SignUpPageView(),
    binding: SignUpPageBindings(),
  ),GetPage(
    name: RoutesConstant.walletPage,
    page: () => WalletPageView(),
    binding: WalletPageBindings(),
  ),GetPage(
    name: RoutesConstant.withdrawalPage,
    page: () => WithdrawalPageView(),
    binding: WithdrawalPageBindings(),
  ),GetPage(
    name: RoutesConstant.settingPage,
    page: () => SettingPageView(),
    binding: SettingPageBindings(),
  ),GetPage(
    name: RoutesConstant.earningsPage,
    page: () => EarningPageView(),
    binding: EarningPageBindings(),
  ),
];
