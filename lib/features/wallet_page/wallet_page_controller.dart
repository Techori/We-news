import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/global.dart' as glb;
import '../../models/transaction.dart';

// Model for a single transaction

class WalletPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  // This TabController is no longer needed for the new design,
  // but we'll leave it in case you want to switch back.
  // We will manage tab state with an RxInt instead.
  late TabController tabController;
  // State for the custom tab bar
  var selectedTabIndex = 0.obs;
    RxDouble walletBalance = 0.0.obs;
  // Lists to hold dummy transaction data
  final RxList<Transaction> allTransactions = <Transaction>[].obs;
  final RxList<Transaction> creditTransactions = <Transaction>[].obs;
  final RxList<Transaction> debitTransactions = <Transaction>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize the TabController
    tabController = TabController(length: 3, vsync: this);
    // Load dummy data when the controller is initialized
    _loadDummyTransactions();
  }

  // Method to change the selected tab
  void changeTab(int index) {
    selectedTabIndex.value = index;
  }


  void reloadPage()
  {
    final transactions = glb.wallet.value.transactions;
    allTransactions.assignAll(transactions);
    creditTransactions.assignAll(
      transactions.where((t) => t.isCredit).toList(),
    );
    debitTransactions.assignAll(
      transactions.where((t) => !t.isCredit).toList(),
    );
    walletBalance.value = glb.wallet.value.currentBalance;

  }

  // Method to populate the lists with dummy data
  void _loadDummyTransactions() {
    // Sample transactions to match the new design's feel

    final transactions = glb.wallet.value.transactions;

    glb.wallet.value.credit(
      5.00,
      Transaction(
        title: "Income",
        date: "2 Aug 2022",
        amount: 5.00,
        isCredit: true,
      ),
    );
    glb.wallet.value.debit(
      1000,
      Transaction(
        title: "Expense",
        date: "21 Dec 2021",
        amount: -1000.00,
        isCredit: false,
      ),
    );
    glb.wallet.value.debit(
      1500.00,
      Transaction(
        title: "Expense",
        date: "11 Apr 2021",
        amount: -1500.00,
        isCredit: false,
      ),
    );
    glb.wallet.value.credit(
      750.00,
      Transaction(
        title: "Freelance Project",
        date: "23 Aug 2025",
        amount: 750.00,
        isCredit: true,
      ),
    );
    glb.wallet.value.credit(
      5000.00,
      Transaction(
        title: "Salary",
        date: "25 Aug 2025",
        amount: 5000.00,
        isCredit: true,
      ),
    );
    glb.wallet.value.debit(
      150.50,
      Transaction(
        title: "Groceries",
        date: "24 Aug 2025",
        amount: -150.50,
        isCredit: false,
      ),
    );
    walletBalance.value = glb.wallet.value.currentBalance;
    allTransactions.assignAll(transactions);
    creditTransactions.assignAll(
      transactions.where((t) => t.isCredit).toList(),
    );
    debitTransactions.assignAll(
      transactions.where((t) => !t.isCredit).toList(),
    );
  }

  void addMoney() {
    TextEditingController amountController = TextEditingController();
    TextEditingController labelController = TextEditingController();
    RxBool isValidated = false.obs;

    Get.defaultDialog(
      title: "💰 Add Money",
      radius: 16, // rounded corners for the dialog
      content: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min, // prevent dialog from being too tall
          children: [
            // Label Input
            TextFormField(
              controller: labelController,
              decoration: InputDecoration(
                labelText: "Label",
                prefixIcon: Icon(Icons.label, color: Colors.blue),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            const SizedBox(height: 12),

            // Amount Input
            TextFormField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Amount",
                prefixIcon: Icon(Icons.currency_rupee, color: Colors.green),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onChanged: (value){
                try {
                  double.parse(value);
                  isValidated.value = true;

                } catch (e) {
                  isValidated.value = false;
                }
              },
              autovalidateMode: AutovalidateMode.always,
              validator: (value) {
                try {
                  double.parse(value!);
                  return null;
                } catch (e) {
                  return "Please enter a valid Amount";
                }
              },
            ),
            const SizedBox(height: 20),

            // Add Money Button
          Obx(()=>
              ElevatedButton(
                onPressed: isValidated.value?()
                    {
                  // Your logic here
                      double amount = double.tryParse(amountController.text.trim())?? 0.0;
                      DateTime date = DateTime.now();
                      String dateString = "${date.day}/${date.month}/${date.year}";
                      Transaction transaction = Transaction(title: labelController.text.trim(), date: dateString, amount: amount, isCredit: true);
                  print("Add Money: ${amountController.text}");
                  glb.wallet.value.credit(amount, transaction);
                  reloadPage();
                  Get.back(); // close dialog after adding
                }:null,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  backgroundColor: isValidated.value?Colors.blue :Colors.grey,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  elevation: 4,
                ),
                child: Text(
                  "Add Money",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              )
          ),
          ],
        ),
      ),
    );
  }


  @override
  void onClose() {
    // Dispose of the controller to free up resources
    tabController.dispose();
    super.onClose();
  }
}
