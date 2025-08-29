import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parichay/features/settings_page/settings_page_controller.dart';
import '../../core/global.dart' as glb;

import '../../navigation/routes_constant.dart';

class SettingPageView extends GetView<SettingPageController> {
  const SettingPageView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    Get.put(SettingPageController());

    return Scaffold(backgroundColor: Colors.grey[50], body: _buildBody());
  }

  Widget _buildBody() {
    return Stack(
      children: [
        Container(
          // Covers top 40% of the screen
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff5459fb), Color(0xff1488cc)],
              stops: [0, 1],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 64),
            _buildHeader(),
            const SizedBox(height: 32),
            Expanded(
              child: Card(
                elevation: 30,
                shape: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.all(Radius.circular(32)),
                ),
                margin: EdgeInsets.all(16),
                color: Colors.white,
                child: Column(
                  children: [
                    _buildUserProfileCard(),
                    _buildSettingsList(),
                    Expanded(child: SizedBox(height: 30)),
                    _buildBottomNavBar(),
                    SizedBox(height: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Header section with the "Settings" title
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      child: Text(
        "Settings",
        style: GoogleFonts.lato(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  // User profile card
  Widget _buildUserProfileCard() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xff7a44e9),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff7a44e9).withOpacity(0.4),
              blurRadius: 5,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white,
              // You can use an Image.network for a real profile picture
              child: Icon(Icons.person, size: 40, color: Color(0xff7a44e9)),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => Text(
                    controller.username.value,
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Obx(
                  () => Text(
                    controller.userEmail.value,
                    style: GoogleFonts.lato(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // List of settings options
  Widget _buildSettingsList() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            _buildSettingsItem(Icons.person_outline, "Profile", () {}),
            _buildSettingsItem(
              Icons.notifications_none,
              "Notifications",
              () {},
            ),
            _buildSettingsItem(Icons.security_outlined, "Security", () {}),
            _buildSettingsItem(Icons.payment_outlined, "Payment", () {}),
            _buildSubscriptionToggleItem(),
            _buildSettingsItem(Icons.help_outline, "Help", () {}),
            _buildSettingsItem(
              Icons.info_outline,
              "About",
              () {},
              hideDivider: true,
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for each item in the settings list
  Widget _buildSettingsItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool hideDivider = false,
  }) {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 12.0,
                horizontal: 8.0,
              ),
              child: Row(
                children: [
                  Icon(icon, color: Colors.grey[600], size: 28),
                  const SizedBox(width: 16),
                  Text(
                    title,
                    style: GoogleFonts.lato(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.grey,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (!hideDivider)
          Divider(height: 1, color: Colors.grey[200], indent: 50),
      ],
    );
  }

  // Subscription toggle item
  Widget _buildSubscriptionToggleItem() {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              controller.toggleSubscription();
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 12.0,
                horizontal: 8.0,
              ),
              child: Row(
                children: [
                  Icon(Icons.subscriptions, color: Colors.grey[600], size: 28),
                  const SizedBox(width: 16),
                  Text(
                    "Subscription",
                    style: GoogleFonts.lato(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  Obx(
                    () => Switch(
                      value: controller.isSubscription.value,
                      onChanged: (value) {
                        controller.toggleSubscription();
                      },
                      activeColor: const Color(0xff7a44e9),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Divider(height: 1, color: Colors.grey[200], indent: 50),
      ],
    );
  }

  void _showSubscriptionAlert() {
    Get.dialog(
      Material(
        type: MaterialType.transparency,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 140),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff6a11cb), Color(0xff2575fc)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: const Icon(
                        Icons.lock,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Premium Feature",
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Unlock with Subscription",
                      style: GoogleFonts.lato(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      "Get access to exclusive features:",
                      style: GoogleFonts.lato(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildFeatureItem(
                      Icons.account_balance_wallet,
                      "Wallet Management",
                    ),
                    _buildFeatureItem(Icons.bar_chart, "Earnings Analytics"),
                    _buildFeatureItem(Icons.trending_up, "Advanced Insights"),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () => Get.back(),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              "Cancel",
                              style: GoogleFonts.lato(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Get.back();
                              // Navigate to subscription page or show subscription options
                              _showSubscriptionOptions();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff6a11cb),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                            ),
                            child: Text(
                              "Subscribe Now",
                              style: GoogleFonts.lato(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  void _showSubscriptionOptions() {
    Get.dialog(
      Material(
        type: MaterialType.transparency,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 150),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff6a11cb), Color(0xff2575fc)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: const Icon(
                        Icons.star,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Choose Your Plan",
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  height: 200,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildPlanOption(
                          "Basic Plan",
                          "₹99",
                          "Monthly",
                          Colors.blue[400]!,
                        ),
                        _buildPlanOption(
                          "Premium",
                          "₹299",
                          "3 Months",
                          Colors.purple[400]!,
                        ),
                        _buildPlanOption(
                          "Pro",
                          "₹599",
                          "6 Months",
                          Colors.orange[400]!,
                        ),
                        _buildPlanOption(
                          "Enterprise",
                          "₹999",
                          "Yearly",
                          Colors.green[400]!,
                        ),

                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                      // Here you would implement the actual subscription logic
                      glb.isSubscription.value = true;
                      Get.snackbar(
                        "Success",
                        "Subscription activated!",
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                        snackPosition: SnackPosition.TOP,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff6a11cb),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                    child: Text(
                      "Activate Subscription",
                      style: GoogleFonts.lato(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanOption(
      String name,
      String price,
      String duration,
      Color color,
      ) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.check, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.lato(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
                Text(
                  "$price - $duration",
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildFeatureItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xff7a44e9), size: 20),
          const SizedBox(width: 12),
          Text(
            text,
            style: GoogleFonts.lato(fontSize: 16, color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        InkWell(
          onTap: () {
            Get.offNamed(RoutesConstant.homePage);
          },
          child: Column(
            children: [
              Icon(Icons.home, color: Colors.grey),
              Text(
                "Home",
                style: GoogleFonts.lato(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            if (glb.isSubscription.value) {
              Get.offNamed(RoutesConstant.walletPage);
            } else {
              _showSubscriptionAlert();
            }
          },
          child: Column(
            children: [
              Stack(
                children: [
                  Icon(Icons.account_balance_wallet, color: Colors.grey),
                  if (!glb.isSubscription.value)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.lock,
                          color: Colors.white,
                          size: 10,
                        ),
                      ),
                    ),
                ],
              ),
              Text(
                "Wallet",
                style: GoogleFonts.lato(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            if (glb.isSubscription.value) {
              Get.offNamed(RoutesConstant.earningsPage);
            } else {
              _showSubscriptionAlert();
            }
          },
          child: Column(
            children: [
              Stack(
                children: [
                  Icon(Icons.bar_chart, color: Colors.grey),
                  if (!glb.isSubscription.value)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.lock,
                          color: Colors.white,
                          size: 10,
                        ),
                      ),
                    ),
                ],
              ),
              Text(
                "Earnings",
                style: GoogleFonts.lato(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
        Column(
          children: [
            Icon(Icons.settings, color: Colors.blue),
            Text(
              "Settings",
              style: GoogleFonts.lato(color: Colors.blue, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}
