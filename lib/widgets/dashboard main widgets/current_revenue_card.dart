import 'package:flutter/material.dart';
import 'package:money_saver/constants/app_colors.dart';
import 'package:money_saver/constants/padding_border_utility.dart';
import 'package:money_saver/models/account_balance_provider.dart';
import 'package:money_saver/widgets/balance_management_dialog.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class CurrentRevenueCard extends StatefulWidget {
  const CurrentRevenueCard({super.key});

  @override
  State<CurrentRevenueCard> createState() => _CurrentRevenueCardState();
}

class _CurrentRevenueCardState extends State<CurrentRevenueCard> {
  void _showBalanceOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.add_circle, color: Colors.green),
              title: const Text('Gelir/Gider Ekle'),
              subtitle: const Text('Yeni işlem ekleyin'),
              onTap: () {
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (context) => const BalanceManagementDialog(),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.blue),
              title: const Text('Başlangıç Bakiyesi'),
              subtitle: const Text('Hesap maaşınızı ayarlayın'),
              onTap: () {
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (context) => const InitialBalanceDialog(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AccountBalanceProvider>(
      builder: (context, balanceProvider, child) {
        final currentBalance = balanceProvider.currentBalance;
        final monthlyYield = balanceProvider.monthlyYieldPercentage;
        final transactionCount = balanceProvider.transactionCount;

        return Container(
          width: 75.w,
          decoration: BoxDecoration(
            borderRadius: PaddingBorderUtility().cardBorderRadius,
            gradient: const LinearGradient(
              colors: [
                AppColors.currentLiquidityCardStart,
                AppColors.currentLiquidityCardEnd,
              ],
              begin: Alignment.topLeft,
              end: Alignment.topRight,
            ),
          ),
          padding: EdgeInsets.all(21.sp),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CURRENT LIQUIDITY',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 12,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        '\$${currentBalance.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 44,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildHeroStat(
                        'MONTHLY YIELD',
                        '${monthlyYield >= 0 ? '+' : ''}${monthlyYield.toStringAsFixed(1)}%',
                        monthlyYield >= 0
                            ? Icons.trending_up
                            : Icons.trending_down,
                      ),
                      const SizedBox(width: 24),
                      Container(width: 1, height: 40, color: Colors.white24),
                      const SizedBox(width: 24),
                      _buildHeroStat(
                        'TRANSACTIONS',
                        '$transactionCount items',
                        null,
                      ),
                    ],
                  ),
                ],
              ),
              // Üç nokta menü butonu - sağ alt köşe
              Positioned(
                bottom: 0,
                right: 0,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: _showBalanceOptions,
                  icon: Icon(Icons.more_vert, color: Colors.white, size: 20.sp),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _buildHeroStat(String label, String value, IconData? icon) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: TextStyle(color: Colors.white60, fontSize: 10)),
      Row(
        children: [
          if (icon != null) Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    ],
  );
}
