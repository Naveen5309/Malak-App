import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:malak/core/utils/colors.dart';

class PrimaryButton extends StatelessWidget {
  final String title;
  final bool isLoading;
  final VoidCallback? onClick;
  final Size? fixedSize;
  final bool safeArea;
  const PrimaryButton({
    super.key,
    required this.title,
    this.isLoading = false, 
    required this.onClick,
    this.fixedSize,
    this.safeArea = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: MalakColors.primary,
        foregroundColor: MalakColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        fixedSize: fixedSize,
        disabledBackgroundColor: Color(0xFF164C63),
      ),
      onPressed: switch (isLoading) {
        true => null,
        false => onClick,
      },
      child: switch (isLoading) {
        false => Center(
          child: Text(
            title,
            //textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.40,
              letterSpacing: -0.40,
            ),
          ),
        ),
        true => LoadingAnimationWidget.twistingDots(
          size: 28,
          rightDotColor: Color(0xFFEBF3F5),
          leftDotColor: Colors.white,
        ),
      },
    );
  }
}
