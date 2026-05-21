import 'dart:ui';
import 'package:money_saver/models/account_balance_model.dart';
import 'package:money_saver/models/transaction_model.dart';

class MonthlyLimitModel {
  String title;
  double totalLimit;
  Color progressColor;
  List<TransactionCategory> categories;

  MonthlyLimitModel({
    required this.title,
    required this.totalLimit,
    required this.progressColor,
    required this.categories,
  });

  double computeCurrentAmount(List<BalanceTransaction> transactions) {
    return transactions
        .where(
          (t) =>
              !t.isIncome &&
              t.category != null &&
              categories.contains(t.category),
        )
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double percent(List<BalanceTransaction> transactions) {
    final current = computeCurrentAmount(transactions);
    return (current / totalLimit).clamp(0.0, 1.0);
  }
}
