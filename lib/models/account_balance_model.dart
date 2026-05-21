import 'package:money_saver/models/transaction_model.dart';

class AccountBalance {
  double initialBalance; // Başlangıç bakiyesi (maaş)
  List<BalanceTransaction> transactions; // Tüm işlemler

  AccountBalance({required this.initialBalance, required this.transactions});

  // Toplam gelir
  double get totalIncome {
    return transactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  // Toplam gider
  double get totalExpense {
    return transactions
        .where((t) => !t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  // Güncel bakiye
  double get currentBalance {
    return initialBalance + totalIncome - totalExpense;
  }

  // Aylık değişim yüzdesi
  double get monthlyYieldPercentage {
    if (initialBalance == 0) return 0;
    final change = currentBalance - initialBalance;
    return (change / initialBalance) * 100;
  }

  // İşlem ekle
  void addTransaction(BalanceTransaction transaction) {
    transactions.add(transaction);
  }

  // Başlangıç bakiyesini güncelle
  void updateInitialBalance(double newBalance) {
    initialBalance = newBalance;
  }
}

class BalanceTransaction {
  final String id;
  final String title;
  final double amount;
  final bool isIncome; // true: gelir, false: gider
  final DateTime date;
  final String? description;
  final TransactionCategory? category;

  BalanceTransaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.isIncome,
    required this.date,
    this.description,
    this.category,
  });

  // JSON'dan oluştur
  factory BalanceTransaction.fromJson(Map<String, dynamic> json) {
    return BalanceTransaction(
      id: json['id'],
      title: json['title'],
      amount: json['amount'].toDouble(),
      isIncome: json['isIncome'],
      date: DateTime.parse(json['date']),
      description: json['description'],
      category: json['category'] != null
          ? TransactionCategory.values.firstWhere(
              (e) => e.name == json['category'],
              orElse: () => TransactionCategory.other,
            )
          : null,
    );
  }

  // JSON'a çevir
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'isIncome': isIncome,
      'date': date.toIso8601String(),
      'description': description,
      'category': category?.name,
    };
  }
}
