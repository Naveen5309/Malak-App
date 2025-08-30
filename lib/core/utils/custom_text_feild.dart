import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/colors.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final String? initialValue;
  final bool? readOnly;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefix;
  final Widget? suffix;
 final void Function(String)? onChanged;

  CustomTextField({
    super.key,
    this.readOnly,
    this.initialValue,
    required this.hintText,
    required this.onChanged,
    this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.prefix,
    this.suffix,
  }) {
    this.controller?.text = initialValue??"";
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      readOnly: readOnly ?? false,
      controller: controller,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      style: TextStyle(fontSize: 20.sp, color: MalakColors.primary),
      cursorColor: Colors.black,
      decoration: InputDecoration(
        hintText: hintText,
        
        hintStyle: TextStyle(
          color: MalakColors.textOnPrimary,
          fontSize: 20.sp,
          fontWeight: FontWeight.w400,
        ),
        fillColor: MalakColors.filledColor,
        filled: true,
        prefixIcon: prefix,
        suffixIcon: Padding(padding: const EdgeInsets.all(8.0), child: suffix),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
