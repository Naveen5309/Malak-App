import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/features/auth_features/pages/login_page/login_page.dart';

class OnBoarding extends ConsumerStatefulWidget {
  const OnBoarding({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OnBoardingState();
}

class _OnBoardingState extends ConsumerState<OnBoarding> {
  final List<String> onBoardingText = ['Prayers', 'Prophesy', 'Encouragement'];

  int currentPageIndex = 0;
  final PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            68.verticalSpace,

            Expanded(
              child: PageView.builder(
                physics: BouncingScrollPhysics(),
                controller: pageController,
                itemCount: OnBoardingPages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPageIndex = index;
                  });
                },
                itemBuilder: (BuildContext context, int index) {
                  // final page = OnBoardingPages[index];
                  return Column(
                    children: [
                      Image.asset(
                        'assets/images/ic_splash2.png',
                        width: 46.sp,
                        height: 56.sp,
                      ),
                      16.verticalSpace,
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Welcome to ',
                              style: TextStyle(
                                color: MalakColors.textOnSecondary,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            TextSpan(
                              text: 'Malak',
                              style: TextStyle(
                                color: MalakColors.textSecondary,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      80.verticalSpace,
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Sharing divine-inspired messages ',
                              style: TextStyle(
                                color: MalakColors.textPrimary,
                                fontSize: 48.sp,
                                fontFamily: 'Josefin Sans',
                                fontWeight: FontWeight.w400,
                                height: 0.90,
                                letterSpacing: -4,
                              ),
                            ),
                            TextSpan(
                              text: 'with your community!',
                              style: TextStyle(
                                color: MalakColors.textPrimary,
                                fontSize: 48.sp,
                                fontWeight: FontWeight.w700,
                                height: 0.90,
                                letterSpacing: -4,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      40.verticalSpace,
                      Text(
                        onBoardingText[index],
                        style: TextStyle(
                          color: MalakColors.textSecondary,
                          fontSize: 48.sp,
                          fontWeight: FontWeight.w700,
                          //  height: 0.90,
                          letterSpacing: -4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 50.h),
              child: SizedBox(
                width: 100,
                height: 6,
                child: Row(
                  children: [
                    ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: OnBoardingPages.length,
                      itemBuilder: (BuildContext context, int index) {
                        final bool isSelected = currentPageIndex == index;
                        return AnimatedContainer(
                          duration: Duration(microseconds: 500),
                          height: 8.h,
                          width: isSelected ? 28.w : 8.w,
                          decoration: ShapeDecoration(
                            color:
                                isSelected
                                    ? MalakColors.textSecondary
                                    : Color(0xFFF20F13).withOpacity(0.30),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return 5.horizontalSpace;
                      },
                    ),
                  ],
                ),
              ),
            ),
            PrimaryButton(
              title: 'Get Started',
              onClick: () {
                if (currentPageIndex < onBoardingText.length - 1) {
                  pageController.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  context.navigateTo(LoginPage());
                }
              },
            ),

            24.verticalSpace,
            Text(
              'Skip now',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                color: MalakColors.textOnPrimary,
                fontWeight: FontWeight.w500,
                height: 1.40,
                letterSpacing: -0.32,
              ),
            ),
            48.verticalSpace,
          ],
        ),
      ),
    );
  }
}

List<Widget> OnBoardingPages = [OnBoarding(), OnBoarding(), OnBoarding()];
