import 'dart:async';
import 'package:flutter/material.dart';
import 'package:vector/core/constants/app_colors.dart';
import 'package:vector/core/constants/app_sizes.dart';
import 'package:vector/core/constants/app_strings.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: isDark
              ? RadialGradient(
                  center: Alignment.center,
                  radius: AppSizes.r1,
                  colors: [
                    AppColors.deepGreen,
                    AppColors.scaffoldDarkBackground,
                  ],
                )
              : null,
          color: isDark ? null : theme.scaffoldBackgroundColor,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 3),

            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: AppSizes.r50,
                  backgroundColor: theme.primaryColor.withOpacity(
                    isDark ? 0.5 : 0.1,
                  ),
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    size: AppSizes.sp50,
                    color: isDark ? AppColors.white : theme.primaryColor,
                  ),
                ),
                CircleAvatar(
                  radius: AppSizes.r12,
                  backgroundColor: AppColors.green,
                  child: Text(
                    AppStrings.V,
                    style: theme.textTheme.displaySmall,
                  ),
                ),
              ],
            ),

            SizedBox(height: AppSizes.h24),

            Text(AppStrings.vector, style: theme.textTheme.displayLarge),

            const Spacer(flex: 2),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSizes.w40),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.initialize,
                        style: theme.textTheme.bodySmall,
                      ),
                      Text(
                        AppStrings.splashPercent,
                        style: TextStyle(
                          color: AppColors.green,
                          fontSize: AppSizes.sp12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.h8),
                  LinearProgressIndicator(value: 0.35, minHeight: AppSizes.h2),
                ],
              ),
            ),

            SizedBox(height: AppSizes.h40),

            Text(AppStrings.lifeStyle, style: theme.textTheme.bodyMedium),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
