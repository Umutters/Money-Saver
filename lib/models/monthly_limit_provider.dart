import 'package:money_saver/models/monthly_limit_model.dart';
import 'package:money_saver/models/transaction_model.dart';
import 'package:flutter/material.dart';

/// Data Provider: Aylık limit verilerini sağlar
class MonthlyLimitProvider {
  static List<MonthlyLimitModel> getDefaultLimits() {
    return [
      MonthlyLimitModel(
        title: "İhtiyaçlar",
        totalLimit: 1500,
        progressColor: const Color(0xFF0047AB),
        categories: [
          TransactionCategory.food,
          TransactionCategory.transport,
          TransactionCategory.bills,
          TransactionCategory.health,
        ],
      ),
      MonthlyLimitModel(
        title: "Yaşam Tarzı",
        totalLimit: 800,
        progressColor: const Color(0xFF006D3E),
        categories: [
          TransactionCategory.shopping,
          TransactionCategory.education,
        ],
      ),
      MonthlyLimitModel(
        title: "Keyfi",
        totalLimit: 250,
        progressColor: const Color(0xFFB22222),
        categories: [
          TransactionCategory.entertainment,
          TransactionCategory.other,
        ],
      ),
    ];
  }
}
