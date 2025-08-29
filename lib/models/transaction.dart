class Transaction {
  final String title;
  final String date; // storing as String, can also use DateTime
  final double amount;
  final bool isCredit; // true for credit, false for debit

  Transaction({
    required this.title,
    required this.date,
    required this.amount,
    required this.isCredit,
  });

  // Convert Transaction to Map
  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "date": date,
      "amount": amount,
      "isCredit": isCredit,
    };
  }

  // Create Transaction from Map
  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      title: json["title"] ?? "",
      date: json["date"] ?? "",
      amount: (json["amount"] ?? 0.0).toDouble(),
      isCredit: json["isCredit"] ?? false,
    );
  }
}
