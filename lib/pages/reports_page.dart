import 'package:flutter/material.dart';
import 'package:health_app/helpers/colors.dart';
import 'package:health_app/helpers/images.dart';
import 'package:health_app/helpers/text_styles.dart';
import 'package:health_app/widgets/report_tile.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBg,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            SizedBox(
              height: 40,
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.grayBack,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 16,
                        color: AppColors.dark,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('Мои отчёты', style: AppTextStyles.reportTitle),
                ],
              ),
            ),

            const SizedBox(height: 8),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Stack(
                        children: [
                          const Positioned(
                            top: 17,
                            left: 16,
                            child: Text(
                              'РЕЗУЛЬТАТ ЗА ВСЁ ВРЕМЯ',
                              style: AppTextStyles.reportSmall,
                            ),
                          ),
                          const Positioned(
                            top: 40,
                            left: 16,
                            child: Text(
                              '-15 кг',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                color: AppColors.green,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 20,
                            right: 16,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.yellowSoft,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Image.asset(
                                  AppImages.wow,
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Column(
                        children: [
                          const ReportTile(
                            date: '20 МАЯ',
                            weight: '68,5',
                            delta: '-1,4',
                            protein: '77,5',
                            fat: '96,5',
                            carbs: '62',
                            down: true,
                          ),
                          const Divider(height: 1, color: AppColors.divider),
                          const ReportTile(
                            date: '21 МАЯ',
                            weight: '69,0',
                            delta: '+0,5',
                            protein: '77,5',
                            fat: '96,5',
                            carbs: '62',
                            down: false,
                          ),
                          const Divider(height: 1, color: AppColors.divider),
                          const ReportTile(
                            date: '22 МАЯ',
                            weight: '68,8',
                            delta: '-0,2',
                            protein: '77,5',
                            fat: '96,5',
                            carbs: '62',
                            down: true,
                          ),
                          const Divider(height: 1, color: AppColors.divider),
                          const ReportTile(
                            date: '23 МАЯ',
                            weight: '69,1',
                            delta: '+0,3',
                            protein: '77,5',
                            fat: '96,5',
                            carbs: '62',
                            down: false,
                          ),
                          const Divider(height: 1, color: AppColors.divider),
                          const ReportTile(
                            date: '24 МАЯ',
                            weight: '68,6',
                            delta: '-0,5',
                            protein: '77,5',
                            fat: '96,5',
                            carbs: '62',
                            down: true,
                          ),
                          const Divider(height: 1, color: AppColors.divider),
                          const ReportTile(
                            date: '25 МАЯ',
                            weight: '68,4',
                            delta: '-0,2',
                            protein: '77,5',
                            fat: '96,5',
                            carbs: '62',
                            down: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [AppColors.orange, AppColors.orangeDeep],
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'Добавить отчёт',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}