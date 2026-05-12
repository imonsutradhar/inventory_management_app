import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../constants/app_colors.dart';

class ProLineChart extends StatelessWidget {
  final String filter;

  const ProLineChart({super.key, required this.filter});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, bottom: 16, left: 16, right: 24),
      height: 300,
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1,
            getDrawingHorizontalLine: (value) {
              return FlLine(color: AppColors.textSecondary.withOpacity(0.1), strokeWidth: 1, dashArray: [5, 5]);
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: 1,
                getTitlesWidget: (value, meta) => _bottomTitleWidgets(value, meta, filter),
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 6,
          minY: 0,
          maxY: 6,
          lineBarsData: [
            LineChartBarData(
              spots: _getChartData(filter),
              isCurved: true,
              color: AppColors.primary,
              barWidth: 4,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [AppColors.primary.withOpacity(0.3), AppColors.primary.withOpacity(0.0)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((LineBarSpot touchedSpot) {
                  return LineTooltipItem(
                    '৳ ${touchedSpot.y.toInt()}K',
                    const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  );
                }).toList();
              },
            ),
          ),
        ),
        duration: const Duration(milliseconds: 250),
      ),
    );
  }

  List<FlSpot> _getChartData(String filter) {
    if (filter == 'Daily') {
      return const [FlSpot(0, 2), FlSpot(1, 1.5), FlSpot(2, 4), FlSpot(3, 3), FlSpot(4, 5), FlSpot(5, 2.5), FlSpot(6, 4)];
    } else if (filter == 'Monthly') {
      return const [FlSpot(0, 3), FlSpot(1, 4), FlSpot(2, 2.5), FlSpot(3, 5), FlSpot(4, 4.5), FlSpot(5, 6), FlSpot(6, 5)];
    }
    return const [FlSpot(0, 1), FlSpot(1, 3), FlSpot(2, 2), FlSpot(3, 5), FlSpot(4, 3.5), FlSpot(5, 5.5), FlSpot(6, 4)];
  }

  Widget _bottomTitleWidgets(double value, TitleMeta meta, String filter) {
    const style = TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold, fontSize: 12);
    String text;

    if (filter == 'Daily') {
      switch (value.toInt()) {
        case 0: text = '8A'; break; case 1: text = '10A'; break; case 2: text = '12P'; break;
        case 3: text = '2P'; break; case 4: text = '4P'; break; case 5: text = '6P'; break;
        case 6: text = '8P'; break; default: text = ''; break;
      }
    } else if (filter == 'Monthly') {
      switch (value.toInt()) {
        case 0: text = 'Jan'; break; case 1: text = 'Feb'; break; case 2: text = 'Mar'; break;
        case 3: text = 'Apr'; break; case 4: text = 'May'; break; case 5: text = 'Jun'; break;
        case 6: text = 'Jul'; break; default: text = ''; break;
      }
    } else {
      switch (value.toInt()) {
        case 0: text = 'Mon'; break; case 1: text = 'Tue'; break; case 2: text = 'Wed'; break;
        case 3: text = 'Thu'; break; case 4: text = 'Fri'; break; case 5: text = 'Sat'; break;
        case 6: text = 'Sun'; break; default: text = ''; break;
      }
    }

    return SideTitleWidget(meta: meta, space: 10, child: Text(text, style: style));
  }
}