import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:parichay/features/wallet_page/wallet_page_controller.dart';
import 'package:parichay/navigation/routes_constant.dart';

import '../../core/global.dart' as glb;
import '../../models/transaction.dart';

class WalletPageView extends GetView<WalletPageController> {
  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    Get.put(WalletPageController());
    return Scaffold(// Set a base background color
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Stack(
      children: [
        // The main content area
        Container(
          height: MediaQuery.of(Get.context!).size.height,
          width: MediaQuery.of(Get.context!).size.width,
          decoration: BoxDecoration(gradient: LinearGradient(
            colors: [Color(0xff1488cc), Color(0xff5459fb)],
            stops: [0, 1],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )

          ),

        ),
        Column(
          children: [
            SizedBox(height: 20,),
            _buildWalletBalanceSection(),
            _buildTransactionHistorySection(),
          ],
        ),
      ],
    );
  }

  // The top blue gradient section with the wallet balance
  Widget _buildWalletBalanceSection() {
    return Card(
      elevation: 20,
      color: Colors.transparent,
     shape: OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.circular(16)),
      margin: EdgeInsets.all(32),
      
      child: Container(
        height: 120,
        decoration: const BoxDecoration(
          gradient:LinearGradient(
            colors: [Color(0xff884efb), Color(0xff00d2ff)],
            stops: [0, 1],
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
          )




            ,borderRadius: BorderRadius.all(Radius.circular(16))
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_balance_wallet,
                color: Colors.white, size: 48),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Wallet Balance",
                  style: GoogleFonts.lato(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Obx(
                  ()=> Text(
                    "₹${controller.walletBalance.value}",
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 36,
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

  // The white card with transaction history and buttons
  Widget _buildTransactionHistorySection() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(30))
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header and Tabs
              Text(
                "Transaction History",
                style: GoogleFonts.lato(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
              mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildCustomTabBar(),
                ],
              ),
              const SizedBox(height: 16),

              // Transaction List
              Expanded(
                child: Obx(() {
                  // Determine which list to show based on the selected tab
                  List<Transaction> transactions;
                  switch (controller.selectedTabIndex.value) {
                    case 1:
                      transactions = controller.creditTransactions;
                      break;
                    case 2:
                      transactions = controller.debitTransactions;
                      break;
                    default:
                      transactions = controller.allTransactions;
                  }
                  return _buildTransactionList(transactions);
                }),
              ),

              // Action Buttons
              _buildActionButtons(),
              const SizedBox(height: 30),
              _buildBottomNavBar()
            ],
          ),
        ),
      ),
    );
  }

  // Custom TabBar implementation
  Widget _buildCustomTabBar() {
    return Obx(
          () => Row(
        children: [
          _buildTabItem("All", 0),
          const SizedBox(width: 20),
          _buildTabItem("Credit", 1),
          const SizedBox(width: 20),
          _buildTabItem("Debit", 2),
        ],
      ),
    );
  }

  // Helper for creating a single tab item
  Widget _buildTabItem(String text, int index) {
    bool isSelected = controller.selectedTabIndex.value == index;
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: Text(
        text,
        style: GoogleFonts.lato(
          color: isSelected ? const Color(0xff5A61F8) : Colors.grey,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 16,
        ),
      ),
    );
  }

  // Builds the scrollable list of transactions
  Widget _buildTransactionList(List<Transaction> transactions) {
    if (transactions.isEmpty) {
      return const Center(child: Text("No transactions found."));
    }
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        return _buildTransactionItem(transaction);
      },
    );
  }

  // Builds a single transaction item card
  Widget _buildTransactionItem(Transaction transaction) {
    final isCredit = transaction.isCredit;
    final statusText = isCredit ? "Credited" : "Debited";
    final statusBgColor = isCredit ? Colors.green[100] : Colors.red[100];
    final statusTextColor = isCredit ? Colors.green[800] : Colors.red[800];
    final amountColor = isCredit ? Colors.green : Colors.red;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,


      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: GoogleFonts.lato(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  transaction.date,
                  style: GoogleFonts.lato(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '₹ ${transaction.amount.abs().toStringAsFixed(2)}',
                  style: GoogleFonts.lato(
                    color: amountColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusBgColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    statusText,
                    style: GoogleFonts.lato(
                        color: statusTextColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  // Builds the "Add Money" and "Withdraw" buttons
  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {controller.addMoney();},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff5A61F8),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Add Money", style: TextStyle(color: Colors.white)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffFF7A59),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Withdraw", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  // Builds the bottom navigation bar
  Widget _buildBottomNavBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        InkWell(
          onTap: (){Get.offNamed(RoutesConstant.homePage);},
          child: Column(
            children: [
              Icon(Icons.home,color: Colors.grey,) ,Text("Home",style: GoogleFonts.lato(color: Colors.grey,fontSize: 12),),
            ],
          ),
        ),
        Column(
          children: [
            Icon(Icons.account_balance_wallet,color: Colors.blue), Text("Wallet",style: GoogleFonts.lato(color: Colors.blue,fontSize: 12)),
          ],
        ),InkWell(
          onTap: (){Get.offNamed(RoutesConstant.earningsPage);},
          child: Column(
            children: [
              Icon(Icons.bar_chart,color: Colors.grey,), Text("Earnings",style: GoogleFonts.lato(color: Colors.grey,fontSize: 12)),
            ],
          ),
        ),InkWell(
          onTap: (){Get.offNamed(RoutesConstant.settingPage);},
          child: Column(
            children: [
              Icon(Icons.settings,color: Colors.grey,), Text("Settings",style: GoogleFonts.lato(color: Colors.grey,fontSize: 12)),
            ],
          ),
        ),

      ],
    );
  }
}
