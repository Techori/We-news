import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Model for a single transaction
class Transaction {
  final String title;
  final String date;
  final double amount;
  final bool isCredit; // true for credit, false for debit

  Transaction({
    required this.title,
    required this.date,
    required this.amount,
    required this.isCredit,
  });
}

class WalletPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  // This TabController is no longer needed for the new design,
  // but we'll leave it in case you want to switch back.
  // We will manage tab state with an RxInt instead.
  late TabController tabController;

  // State for the custom tab bar
  var selectedTabIndex = 0.obs;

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

  // Method to populate the lists with dummy data
  void _loadDummyTransactions() {
    // Sample transactions to match the new design's feel
    final transactions = [
      Transaction(title: "Income", date: "2 Aug 2022", amount: 5.00, isCredit: true),
      Transaction(title: "Expense", date: "21 Dec 2021", amount: -1000.00, isCredit: false),
      Transaction(title: "Expense", date: "11 Apr 2021", amount: -1500.00, isCredit: false),
      Transaction(title: "Salary", date: "25 Aug 2025", amount: 5000.00, isCredit: true),
      Transaction(title: "Groceries", date: "24 Aug 2025", amount: -150.50, isCredit: false),
      Transaction(title: "Freelance Project", date: "23 Aug 2025", amount: 750.00, isCredit: true),
    ];

    // Populate the main list
    allTransactions.assignAll(transactions);

    // Filter transactions into credit and debit lists
    creditTransactions.assignAll(transactions.where((t) => t.isCredit).toList());
    debitTransactions.assignAll(transactions.where((t) => !t.isCredit).toList());
  }

  @override
  void onClose() {
    // Dispose of the controller to free up resources
    tabController.dispose();
    super.onClose();
  }
}
