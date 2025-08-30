import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';

class ChangePassword extends ConsumerStatefulWidget {
  const ChangePassword({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends ConsumerState<ChangePassword> {
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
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
                        ' Change Password',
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
              24.verticalSpace,
              _buildPasswordField(controller: _oldPasswordController, hintText: 'Old Password'),
              12.verticalSpace,
              _buildPasswordField(controller: _newPasswordController, hintText: 'New Password'),
              12.verticalSpace,
              _buildPasswordField(
                controller: _confirmPasswordController,
                hintText: 'Confirm Password',
                confirmValidator: true,
              ),
              350.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: PrimaryButton(
                  title: 'Save Password',
                  onClick: () {
                    if (_formKey.currentState?.validate() ?? false) {}
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
    bool confirmValidator = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: TextFormField(
        controller: controller,
        cursorColor: Colors.black,
        style: TextStyle(fontSize: 20.sp, color: MalakColors.primary),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $hintText';
          }
          if (confirmValidator && value != _newPasswordController.text) {
            return 'Passwords do not match';
          }
          return null;
        },
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: MalakColors.textOnPrimary,
            fontSize: 20.sp,
            fontWeight: FontWeight.w400,
          ),
          fillColor: MalakColors.filledColor,
        ),
      ),
    );
  }
}
