import 'package:flutter/material.dart';
import 'package:money_saver/constants/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.appBarColor,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.transparent,
          backgroundImage: Image.asset(
            'assets/images/dashboard_avatar.png',
          ).image,
        ),
      ),
      title: Text(
        'The Financial Atelier',
        style: TextStyle(color: Color(0xFF0040A1), fontWeight: FontWeight.bold),
      ),
      actions: [
        // Test butonu - İhtiyaçlar kategorisine 100₺ ekle
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.notifications, color: Color(0xFF0040A1)),
        ),
      ],
    );
  }
}
