import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/constants/app_colors.dart';
import '../../../app/constants/app_text_styles.dart';
import '../../../app/constants/app_values.dart';
import '../../../app/responsive/screen_utils.dart';
import '../viewmodels/order_vm.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<OrderVM>();
    ScreenUtilHelper.init(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Order History'),
        backgroundColor: AppColors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Obx(() {
            if (vm.orderHistory.isEmpty) {
              return Center(
                child: Text(
                  'No history',
                  style: AppTextStyles.heading2.copyWith(
                    fontSize: ScreenUtilHelper.fontSize(20),
                  ),
                ),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(AppValues.paddingM),
                vertical: ScreenUtilHelper.height(100),
              ),
              itemCount: vm.orderHistory.length,
              itemBuilder: (context, index) {
                final o = vm.orderHistory[index];
                return Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: ScreenUtilHelper.height(AppValues.paddingS),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      ScreenUtilHelper.radius(AppValues.radiusM),
                    ),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(
                            ScreenUtilHelper.radius(AppValues.radiusM),
                          ),
                          border: Border.all(color: Colors.white24),
                          boxShadow: AppValues.lightShadow,
                        ),
                        padding: EdgeInsets.all(
                          ScreenUtilHelper.width(AppValues.paddingM),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(
                                ScreenUtilHelper.width(AppValues.paddingS),
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.deepPurple.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(
                                  ScreenUtilHelper.radius(AppValues.radiusM),
                                ),
                              ),
                              child: const Icon(
                                Icons.receipt_long,
                                color: AppColors.white,
                              ),
                            ),
                            SizedBox(
                              width: ScreenUtilHelper.width(AppValues.paddingM),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    o.restaurantName,
                                    style: AppTextStyles.bodyAccentOrange.copyWith(
                                      fontSize: ScreenUtilHelper.fontSize(14),
                                    ),
                                  ),
                                  SizedBox(height: ScreenUtilHelper.height(4)),
                                  Text(
                                    'Delivered to ${o.customerName}',
                                    style: AppTextStyles.bodyAccentYellow.copyWith(
                                      fontSize: ScreenUtilHelper.fontSize(12),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '\$${o.amount.toStringAsFixed(2)}',
                              style: AppTextStyles.bodyAccentGreen.copyWith(
                                fontSize: ScreenUtilHelper.fontSize(14),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}
