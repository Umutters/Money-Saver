import 'package:flutter/material.dart';
import 'package:money_saver/models/account_balance_model.dart';
import 'package:money_saver/models/monthly_limit_model.dart';

class BuildMonthlyLimitCard extends StatelessWidget {
  final List<MonthlyLimitModel> myLimits;
  final List<BalanceTransaction> transactions;

  const BuildMonthlyLimitCard({
    super.key,
    required this.myLimits,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xFFFFFFFF).withOpacity(0.8),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(),
          const SizedBox(height: 16),
          ...myLimits.asMap().entries.map((entry) {
            final index = entry.key;
            final limit = entry.value;
            final current = limit.computeCurrentAmount(transactions);
            final isOverLimit = current > limit.totalLimit;

            return Column(
              children: [
                if (index > 0) const SizedBox(height: 12),
                _buildLimitRow(
                  limit.title,
                  current,
                  limit.totalLimit.toDouble(),
                  limit.progressColor,
                  isOverLimit: isOverLimit,
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

Widget _buildHeader() {
  return Row(
    children: [
      Text(
        'Monthly Limit',
        style: TextStyle(
          color: Color(0x141B2C).withOpacity(1),
          fontSize: 15,
          letterSpacing: 2,
        ),
      ),
      const Spacer(),
      Text(
        'March 2024',
        style: TextStyle(color: Color(0x141B2C).withOpacity(1), fontSize: 15),
      ),
    ],
  );
}

Widget _buildLimitRow(
  String title,
  double current,
  double total,
  Color color, {
  bool isOverLimit = false,
}) {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          ),
          RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              children: [
                TextSpan(
                  text: "₺${current.toInt().toString()} ",
                  style: TextStyle(
                    color: isOverLimit ? Colors.red.shade800 : Colors.black,
                  ),
                ),
                TextSpan(
                  text: "/ ₺${total.toInt().toString()}",
                  style: const TextStyle(color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 10),
      ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: LinearProgressIndicator(
          value: current / total > 1 ? 1.0 : current / total,
          minHeight: 12,
          backgroundColor: color.withOpacity(0.1),
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ),
    ],
  );
}
