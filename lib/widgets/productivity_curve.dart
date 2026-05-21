import 'package:flutter/material.dart';
import 'package:money_saver/constants/app_colors.dart';
import 'package:fl_chart/fl_chart.dart';

class ProductivityCurve extends StatefulWidget {
  const ProductivityCurve({super.key});

  @override
  State<ProductivityCurve> createState() => _ProductivityCurveState();
}

class _ProductivityCurveState extends State<ProductivityCurve> {
  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32.0),
      decoration: BoxDecoration(
        color: AppColors.appBarColor,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık
          const Text(
            'Verimlilik Eğrisi',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3142),
            ),
          ),
          const SizedBox(height: 8),

          // Alt başlık
          const Text(
            'Tasarruf hızınız %8 arttı',
            style: TextStyle(fontSize: 16, color: Color(0xFF8A8A8A)),
          ),

          const SizedBox(height: 40),

          // Bar Chart with fl_chart
          SizedBox(
            height: 120,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceEvenly,
                maxY: 100,
                barTouchData: BarTouchData(
                  enabled: true,
                  touchCallback: (FlTouchEvent event, barTouchResponse) {
                    setState(() {
                      if (!event.isInterestedForInteractions ||
                          barTouchResponse == null ||
                          barTouchResponse.spot == null) {
                        hoveredIndex = null;
                        return;
                      }
                      hoveredIndex =
                          barTouchResponse.spot!.touchedBarGroupIndex;
                    });
                  },
                ),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                gridData: FlGridData(show: false),
                barGroups: [
                  _buildBarGroup(0, 40),
                  _buildBarGroup(1, 50),
                  _buildBarGroup(2, 45),
                  _buildBarGroup(3, 65),
                  _buildBarGroup(4, 85),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Alt bilgi
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'GÜNLÜK ORT.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF8A8A8A),
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '\$42.15',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3142),
                    ),
                  ),
                ],
              ),
              // Aşağı ok ikonu
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF00714B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.trending_down,
                  color: Color(0xFF00714B),
                  size: 32,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  BarChartGroupData _buildBarGroup(int x, double value) {
    final bool isHovered = hoveredIndex == x;
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: value,
          color: isHovered ? const Color(0xFF4A90E2) : const Color(0xFFD1D9E6),
          width: 32,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        ),
      ],
    );
  }
}
