import 'package:flutter/material.dart';
import 'package:health_app/helpers/colors.dart';

class BackChevron extends StatelessWidget {
  const BackChevron({super.key, this.size = 20, this.color = AppColors.dark});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.arrow_forward_ios, size: size, color: color);
  }
}

class ExitArrow extends StatelessWidget {
  const ExitArrow({super.key, this.size = 18, this.color = AppColors.dark});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.logout, size: size, color: color);
  }
}