import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/features/home_features/home_pages/view/bottombar.dart';
import 'package:malak/features/onboading/onboarding.dart';
import 'package:malak/core/service/local_storage_service.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      final isLoggedIn = ref.watch(localStorageServiceProvider).getUserLoginSaved();
      if (isLoggedIn) {
        context.navigateAndRemoveUntil(BottomBar());
      } else {
        context.navigateTo(OnBoarding());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(gradient: MalakColors.primaryGradient),
        child: Stack(
          children: [
            Image.asset('assets/images/ic_splash.png', height: 546.sp, width: 376.sp),
            Align(
              alignment: Alignment(0, -0.1),
              child: Image.asset('assets/images/ic_splash2.png', width: 80.sp, height: 100.sp),
            ),
            Align(
              alignment: Alignment(0, 0.14),
              child: Text(
                'Malak',
                style: TextStyle(
                  fontSize: 56.sp,
                  fontWeight: FontWeight.w400,
                  color: MalakColors.textPrimary,
                ),
              ),
            ),
            Align(
              alignment: Alignment(0, 0.9),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/ic_logo.png', height: 24.sp, width: 24.sp),
                  6.horizontalSpace,
                  Text(
                    'Real Bold Truth ',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: MalakColors.text,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
