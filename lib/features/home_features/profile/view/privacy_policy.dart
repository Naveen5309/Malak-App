import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          24.verticalSpace,
          Row(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(left: 14),
                    child: Image.asset(
                      'assets/images/ic_back_arrow.png',
                      height: 24.h,
                      width: 24.w,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    textAlign: TextAlign.center,
                    'Privacy Policy',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      color: MalakColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          24.verticalSpace,
          Divider(color: Color(0xFFE8E6EA), thickness: 1),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'What is Lorem Ipsum?',
              style: TextStyle(
                color: MalakColors.primary,
                fontSize: 40.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchang",
              style: TextStyle(
                color: MalakColors.chatContainer,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                height: 1.30,
                letterSpacing: -0.32,
              ),
            ),
          ),
          32.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Why do we use it?',
              style: TextStyle(
                color: MalakColors.primary,
                fontSize: 40.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              ''' It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. 

Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. 

Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by''',
              style: TextStyle(
                color: MalakColors.chatContainer,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                height: 1.30,
                letterSpacing: -0.32,
              ),
            ),
          ),
          32.verticalSpace,
        ],
      ),
    );
  }
}
