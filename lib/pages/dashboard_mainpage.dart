import 'package:flutter/material.dart';
import 'package:money_saver/constants/app_colors.dart';
import 'package:money_saver/models/account_balance_provider.dart';
import 'package:money_saver/models/monthly_limit_provider.dart';
import 'package:money_saver/models/transaction_model.dart';
import 'package:money_saver/product/widgets/custom_appbar.dart';
import 'package:money_saver/widgets/dashboard%20main%20widgets/balance_transaction_card.dart';
import 'package:money_saver/widgets/dashboard%20main%20widgets/build_quick_record.dart';
import 'package:money_saver/widgets/dashboard%20main%20widgets/current_revenue_card.dart';
import 'package:money_saver/widgets/dashboard%20main%20widgets/monthly_limit_card.dart';
import 'package:money_saver/widgets/dashboard%20main%20widgets/quick_transaction_dialog.dart';
import 'package:money_saver/widgets/dashboard%20main%20widgets/section_header.dart';
import 'package:money_saver/widgets/productivity_curve.dart';
import 'package:provider/provider.dart';

class DashboardMainPage extends StatefulWidget {
  const DashboardMainPage({super.key});

  @override
  State<DashboardMainPage> createState() => _DashboardMainPageState();
}

class _DashboardMainPageState extends State<DashboardMainPage> {
  // Scroll controller ve FAB görünürlük kontrolü
  late ScrollController _scrollController;
  bool _isFabVisible = true;
  double _lastScrollPosition = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  /// FAB görünürlük kontrolü için scroll listener
  void _scrollListener() {
    final currentScrollPosition = _scrollController.position.pixels;

    if (currentScrollPosition > _lastScrollPosition &&
        currentScrollPosition > 50) {
      // Aşağı kaydırıyor
      if (_isFabVisible) {
        setState(() => _isFabVisible = false);
      }
    } else if (currentScrollPosition < _lastScrollPosition) {
      // Yukarı kaydırıyor
      if (!_isFabVisible) {
        setState(() => _isFabVisible = true);
      }
    }

    _lastScrollPosition = currentScrollPosition;
  }

  /// Hızlı işlem ekleme dialog'unu göster
  void _showQuickTransactionDialog() {
    showDialog(
      context: context,
      builder: (context) => QuickTransactionDialog(onTransactionAdded: (_) {}),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _buildAnimatedFAB(),
      appBar: CustomAppBar(),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            children: [
              const CurrentRevenueCard(),
              const SizedBox(height: 24),
              buildQuickRecord(
                'Quick Record',
                Icons.add_circle,
                AppColors.quickRecordCardColor,
                AppColors.quickRecordIconColor,
                onTap: _showQuickTransactionDialog,
              ),
              const SizedBox(height: 18),
              buildQuickRecord(
                'Pay Bill',
                Icons.payments,
                AppColors.payBillCardColor,
                AppColors.payBillIconColor,
                onTap: _showQuickTransactionDialog,
              ),
              const SizedBox(height: 18),
              BuildMonthlyLimitCard(
                myLimits: MonthlyLimitProvider.getDefaultLimits(),
                transactions: context
                    .watch<AccountBalanceProvider>()
                    .transactions,
              ),
              const SizedBox(height: 18),
              ProductivityCurve(),
              const SizedBox(height: 18),
              SectionHeader(
                title: "Son İşlemler",
                actionText: "Geçmişi Görüntüle",
                onActionTap: () {
                  // TODO: Navigate to full transaction history
                },
              ),
              // Son 3 işlemi göster
              ...context
                  .watch<AccountBalanceProvider>()
                  .transactions
                  .take(3)
                  .map((t) => BalanceTransactionCard(transaction: t)),
                   
            ],
          ),
        ),
      ),
    );
  }

  /// Animasyonlu FAB widget'ı
  Widget _buildAnimatedFAB() {
    return AnimatedSlide(
      duration: const Duration(milliseconds: 300),
      offset: _isFabVisible ? Offset.zero : const Offset(0, 2),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: _isFabVisible ? 1.0 : 0.0,
        child: FloatingActionButton(
          onPressed: _showQuickTransactionDialog,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
