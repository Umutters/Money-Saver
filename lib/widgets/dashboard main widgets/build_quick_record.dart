import 'package:flutter/material.dart';
import 'package:money_saver/constants/padding_border_utility.dart';
import 'package:sizer/sizer.dart';

Widget buildQuickRecord(
  String title,
  IconData icon,
  Color color,
  Color iconColor, {
  VoidCallback? onTap,
}) {
  {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: PaddingBorderUtility().cardBorderRadius,
        ),
        padding: PaddingBorderUtility().cardPadding,
        width: 85.w,
        height: 12.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Icon(icon, color: iconColor, size: 22.sp),
                ),
                const Spacer(),
                Text(
                  title,
                  style: TextStyle(
                    color: iconColor.withOpacity(0.8), // HTML: opacity-40
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: iconColor.withOpacity(0.4), // HTML: opacity-40
              size: 20.sp,
            ),
          ],
        ),
      ),
    );
  }
}
