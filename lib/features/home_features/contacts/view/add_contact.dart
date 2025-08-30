import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';

class AddContact extends ConsumerStatefulWidget {
  const AddContact({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AddContactState();
}
class _AddContactState extends ConsumerState<AddContact> {

    File? _image;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }
 @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 24),
        child: Column(
          children: [
            68.verticalSpace,
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          context.pop();
                        },
                        child: Image.asset(
                          'assets/images/ic_back_arrow.png',
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                      60.verticalSpace,
                      Text(
                        maxLines: 2,
                        'Add New Contact',
                        style: TextStyle(
                          color: MalakColors.textPrimary,
                          fontSize: 40.sp,
                          fontWeight: FontWeight.w400,
                          height: 1,
                          letterSpacing: -2.40,
                        ),
                      ),
                      24.verticalSpace,
                      Row(
                        children: [
                          InkWell(
                            onTap: _pickImage,
                            child:
                                _image == null
                                    ? Image.asset(
                                      'assets/images/ic_image_picker.png',
                                      height: 70.h,
                                      width: 70.w,
                                    )
                                    : CircleAvatar(
                                      radius: 40,
                                      backgroundImage: FileImage(_image!), 
                                    ),
                          ),
                          16.horizontalSpace,
                          InkWell(
                            onTap: _pickImage,
                            child: Text(
                              'Add Profile Photo',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: MalakColors.textSecondary,
                                height: 1.70,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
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
            24.verticalSpace,
            Padding(
              padding: EdgeInsets.only(right: 24),
              child: TextFormField(
                cursorColor: Colors.black,
                style: TextStyle(fontSize: 20.sp, color: MalakColors.primary),
                decoration: InputDecoration(
                  hintText: 'Full name',
                  hintStyle: TextStyle(
                    color: MalakColors.textOnPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                  ),

                  fillColor: MalakColors.filledColor,
                ),
              ),
            ),
            12.verticalSpace,
            Padding(
              padding: EdgeInsets.only(right: 24),
              child: TextFormField(
                style: TextStyle(fontSize: 20.sp, color: MalakColors.primary),
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  hintText: 'Email address',
                  hintStyle: TextStyle(
                    color: MalakColors.textOnPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  fillColor: MalakColors.filledColor,
                ),
              ),
            ),
            12.verticalSpace,
            Padding(
              padding: EdgeInsets.only(right: 24),
              child: TextFormField(
                style: TextStyle(fontSize: 20.sp, color: MalakColors.primary),
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  hintText: 'Phone number',
                  hintStyle: TextStyle(
                    color: MalakColors.textOnPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  fillColor: MalakColors.filledColor,
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 70,
                      child: Row(
                        children: [
                          Image.asset(
                            'assets/images/ic_flag.png',
                            height: 22.h,
                            width: 31.w,
                          ),
                          12.horizontalSpace,
                          Image.asset(
                            'assets/images/ic_vector.png',
                            height: 12.h,
                            width: 12.w,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            12.verticalSpace,
          
            12.verticalSpace,
            Padding(
              padding: EdgeInsets.only(right: 24),
              child: TextFormField(
                style: TextStyle(fontSize: 20.sp, color: MalakColors.primary),
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  hintText: 'Address',
                  hintStyle: TextStyle(
                    color: MalakColors.textOnPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  fillColor: MalakColors.filledColor,
                ),
              ),
            ),
            24.verticalSpace,
            Padding(
              padding: EdgeInsets.only(right: 24),
              child: PrimaryButton(title: 'Add now', onClick: () {}),
            ),
          ],
        ),
      ),
    );
  }
}
