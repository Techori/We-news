import 'dart:convert';
import 'package:parichay/models/transaction.dart';

class Wallet {
  String walletId;
  String userId;
  double currentBalance;
  DateTime lastUpdated;
  List<Transaction> transactions;

  Wallet(
      this.walletId,
      this.userId,
      this.currentBalance,
      this.lastUpdated,
      this.transactions,
      );

  Map<String, dynamic> toMap() {
    return {
      "walletId": walletId,
      "userId": userId,
      "currentBalance": currentBalance,
      "lastUpdated": lastUpdated.toIso8601String(),
      "transactions": transactions.map((t) => t.toJson()).toList(),
    };
  }

  String toJson() => jsonEncode(toMap());

  factory Wallet.fromJson(Map<String, dynamic> data) {
    return Wallet(
      data["walletId"] ?? "",
      data["userId"] ?? "",
      (data["currentBalance"] ?? 0.0).toDouble(),
      data["lastUpdated"] != null
          ? DateTime.parse(data["lastUpdated"])
          : DateTime.now(),
      data["transactions"] != null
          ? List<Transaction>.from(
          data["transactions"].map((t) => Transaction.fromJson(t)))
          : [],
    );
  }

  void credit(double amount, Transaction transaction) {
    currentBalance += amount;
    transactions.insert(0, transaction); // Insert at the very beginning
    lastUpdated = DateTime.now();
  }

  void debit(double amount, Transaction transaction) {
    if (currentBalance >= amount) {
      currentBalance -= amount;
      transactions.insert(0, transaction); // Insert at the very beginning
      lastUpdated = DateTime.now();
    } else {
      throw Exception("Insufficient balance");
    }
  }
}
