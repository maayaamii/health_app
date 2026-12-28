import 'package:flutter/material.dart';
import 'package:health_app/helpers/colors.dart';
import 'package:health_app/helpers/text_styles.dart';

class MenuRow extends StatelessWidget {
  const MenuRow({
    super.key,
    required this.icon,
    required this.title,
    this.showChevron = true,
  });

  final IconData icon;
  final String title;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: Row(
        children: [
          const SizedBox(width: 16),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.tileBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(icon, size: 22, color: AppColors.dark),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.menuItem,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (showChevron)
            const Padding(
              padding: EdgeInsets.only(right: 20),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.dark,
              ),
            )
          else
            const SizedBox(width: 20),
        ],
      ),
    );
  }
}