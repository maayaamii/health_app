import 'package:flutter/material.dart';
import 'package:health_app/helpers/colors.dart';
import 'package:health_app/helpers/text_styles.dart';

class ReportTile extends StatelessWidget {
  const ReportTile({
    super.key,
    required this.date,
    required this.weight,
    required this.delta,
    required this.protein,
    required this.fat,
    required this.carbs,
    this.down = true,
  });

  final String date;
  final String weight;
  final String delta;
  final String protein;
  final String fat;
  final String carbs;
  final bool down;

  @override
  Widget build(BuildContext context) {
    final arrowColor = down ? AppColors.green : AppColors.red;
    final boxColor = down ? AppColors.greenSoft : AppColors.pinkSoft;

    return SizedBox(
      height: 64,
      child: Row(
        children: [
          const SizedBox(width: 16),
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: boxColor,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              down ? Icons.arrow_downward : Icons.arrow_upward,
              size: 14,
              color: arrowColor,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(date, style: AppTextStyles.reportSmall),
              const SizedBox(height: 2),
              Row(
                children: [
                  Text(weight, style: AppTextStyles.reportValue),
                  const SizedBox(width: 8),
                  Text(
                    delta,
                    style: AppTextStyles.reportDelta.copyWith(
                      color: arrowColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                Text('т $protein', style: AppTextStyles.reportValue),
                const SizedBox(width: 12),
                Text('б $fat', style: AppTextStyles.reportValue),
                const SizedBox(width: 12),
                Text('н $carbs', style: AppTextStyles.reportValue),
              ],
            ),
          ),
        ],
      ),
    );
  }
}