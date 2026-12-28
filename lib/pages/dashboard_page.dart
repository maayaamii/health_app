import 'package:flutter/material.dart';
import 'package:health_app/helpers/colors.dart';
import 'package:health_app/helpers/text_styles.dart';
import 'package:health_app/pages/reports_page.dart';
import 'package:health_app/widgets/menu_row.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 22),
              Text('Алёна Водонаева', style: AppTextStyles.nameTitle),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                height: 172,
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFC5C5C5).withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    const Positioned(
                      top: 25,
                      left: 18,
                      child: Text('Цели', style: AppTextStyles.cardTitle),
                    ),
                    Positioned(
                      top: 60,
                      left: 16,
                      right: 16,
                      child: Text(
                        'Уточните свою суточную норму КБЖУ с куратором курса.',
                        style: AppTextStyles.cardSubtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Positioned(
                      top: 116,
                      left: 16,
                      child: Container(
                        width: 128,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.orangeDeep,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Text(
                            'Задать цели',
                            style: AppTextStyles.buttonWhite,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ReportsPage(),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 112,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Мои отчёты',
                                style: AppTextStyles.sectionTitle,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '12 отчётов',
                                style: AppTextStyles.counter,
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: AppColors.dark,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Column(
                  children: const [
                    MenuRow(
                      icon: Icons.account_balance_wallet_outlined,
                      title: 'Оплата продлений',
                    ),
                    Divider(height: 1, color: AppColors.divider),
                    MenuRow(
                      icon: Icons.phone_iphone,
                      title: 'Подтвердить номер телефона',
                    ),
                    Divider(height: 1, color: AppColors.divider),
                    MenuRow(
                      icon: Icons.help_outline,
                      title: 'Помощь',
                      showChevron: false,
                    ),
                    Divider(height: 1, color: AppColors.divider),
                    MenuRow(
                      icon: Icons.logout,
                      title: 'Выйти из аккаунта',
                      showChevron: false,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}