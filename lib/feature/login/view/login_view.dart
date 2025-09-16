import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/constants/app_colors.dart';
import '../../../app/constants/app_text_styles.dart';
import '../../../app/constants/app_values.dart';
import '../../../app/responsive/screen_utils.dart';
import '../../home/viewmodels/order_vm.dart';
import '../view_model/auth_vm.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView>
    with SingleTickerProviderStateMixin {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final authVM = Get.put(AuthVM());
  final orderVM = Get.put(OrderVM());

  late AnimationController _animController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeIn),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return Scaffold(
      body: Stack(
        children: [
          // Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Login Form
          FadeTransition(
            opacity: _fadeAnimation,
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtilHelper.width(AppValues.paddingL),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Logo/Icon
                    Container(
                      padding: EdgeInsets.all(
                        ScreenUtilHelper.width(AppValues.paddingM),
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.delivery_dining,
                        color: AppColors.white,
                        size: ScreenUtilHelper.scaleAll(64),
                      ),
                    ),
                    SizedBox(height: ScreenUtilHelper.height(AppValues.paddingL)),
                    // Header Text
                    Text(
                      "Welcome Back!",
                      style: AppTextStyles.heading1.copyWith(
                        fontSize: ScreenUtilHelper.fontSize(22),
                      ),
                    ),
                    SizedBox(height: ScreenUtilHelper.height(AppValues.paddingS)),
                    Text(
                      "Sign in to continue",
                      style: AppTextStyles.subheading.copyWith(
                        fontSize: ScreenUtilHelper.fontSize(14),
                      ),
                    ),
                    SizedBox(height: ScreenUtilHelper.height(AppValues.paddingL)),
                    // Email Field
                    TextField(
                      controller: emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email, color: AppColors.white),
                        hintText: 'Email',
                        hintStyle: AppTextStyles.subheading.copyWith(
                          fontSize: ScreenUtilHelper.fontSize(14),
                        ),
                        filled: true,
                        fillColor: AppColors.white.withOpacity(0.2),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            ScreenUtilHelper.radius(AppValues.radiusXL),
                          ),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      style: AppTextStyles.bodyWhite.copyWith(
                        fontSize: ScreenUtilHelper.fontSize(14),
                      ),
                    ),
                    SizedBox(height: ScreenUtilHelper.height(AppValues.paddingM)),
                    // Password Field
                    TextField(
                      controller: passCtrl,
                      obscureText: true,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock, color: AppColors.white),
                        hintText: 'Password',
                        hintStyle: AppTextStyles.subheading.copyWith(
                          fontSize: ScreenUtilHelper.fontSize(14),
                        ),
                        filled: true,
                        fillColor: AppColors.white.withOpacity(0.2),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            ScreenUtilHelper.radius(AppValues.radiusXL),
                          ),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      style: AppTextStyles.bodyWhite.copyWith(
                        fontSize: ScreenUtilHelper.fontSize(14),
                      ),
                    ),
                    SizedBox(height: ScreenUtilHelper.height(AppValues.paddingL)),
                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      height: ScreenUtilHelper.height(50),
                      child: ElevatedButton(
                        onPressed: () async {
                          if (await authVM.login(
                              emailCtrl.text, passCtrl.text)) {
                            orderVM.assignDummyOrder();
                            Get.offNamed('/order');
                          } else {
                            Get.snackbar(
                              'Error',
                              'Invalid credentials',
                              backgroundColor: AppColors.red,
                              colorText: AppColors.white,
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              ScreenUtilHelper.radius(AppValues.radiusXL),
                            ),
                          ),
                          padding: EdgeInsets.zero,
                          elevation: 5,
                          backgroundColor: AppColors.transparent,
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.accentOrange,
                                AppColors.accentRed,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(
                              ScreenUtilHelper.radius(AppValues.radiusXL),
                            ),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            child: Text(
                              'Login',
                              style: AppTextStyles.button.copyWith(
                                fontSize: ScreenUtilHelper.fontSize(16),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: ScreenUtilHelper.height(AppValues.paddingM)),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontSize: ScreenUtilHelper.fontSize(12),
                          color: AppColors.white70,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
