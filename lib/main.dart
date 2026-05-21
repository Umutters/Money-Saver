import 'package:flutter/material.dart';
import 'package:money_saver/Theme/theme.dart';
import 'package:money_saver/models/account_balance_provider.dart';
import 'package:money_saver/pages/dashboard_mainpage.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (_) => AccountBalanceProvider.getDefault(),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            theme: MyTheme().themeData,
            home: const DashboardMainPage(),
          ),
        );
      },
    );
  }
}
