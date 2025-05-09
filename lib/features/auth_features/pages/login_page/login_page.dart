import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/colors.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            68.verticalSpace,

            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/images/ic_splash2.png',
                      width: 46.sp,
                      height: 56.sp,
                    ),
                    20.verticalSpace,
                    SizedBox(
                      width: 270,
                      child: Text(
                        'Hello, \nLogin to your account',
                        style: TextStyle(
                          color: MalakColors.textPrimary,
                          fontSize: 40.sp,
                          fontWeight: FontWeight.w400,
                          height: 1,
                          letterSpacing: -2.40,
                        ),
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Image.asset(
                    'assets/images/ic_wing.png',
                    height: 214.sp,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
