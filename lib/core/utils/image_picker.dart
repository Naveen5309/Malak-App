import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/network_image.dart';

class ImagePickerForm extends FormField<XFile> {
  final BuildContext context;
  final String? image;

  ImagePickerForm({
    Key? key,
    this.image,
    required this.context,
    FormFieldSetter<XFile>? onSaved,
    String? Function(XFile?)? validator,
    bool autovalidate = false,
  }) : super(
         key: key,
         onSaved: onSaved,
         validator: validator,
         builder: (FormFieldState<XFile?> state) {
           return InkWell(
             onTap: () async {
               final pickedImage = await showDialog(
                 barrierDismissible: true,
                 context: context,
                 builder: (context) {
                   return const ImagePickerOptions();
                 },
               );
               if (pickedImage != null) {
                 state.didChange(pickedImage);
               }
             },
             child: Builder(
               builder: (context) {
                 return Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     if (state.value != null)
                       Row(
                         children: [
                           Center(
                             child: ClipOval(
                               child: Image.file(
                                 File(state.value!.path),
                                 height: 80.h,
                                 width: 80.w,
                                 fit: BoxFit.cover,
                               ),
                             ),
                           ),
                           10.horizontalSpace,
                           Text(
                             'Edit Profile Picture',
                             style: TextStyle(
                               fontSize: 15.sp,
                               fontWeight: FontWeight.w700,
                               color: MalakColors.textSecondary,
                             ),
                           ),
                         ],
                       )
                     else if (image != null && image.trim().isNotEmpty)
                       Row(
                         children: [
                           SizedBox(
                             width: MediaQuery.of(context).size.width * 0.2,
                             height: 77.h,
                             child: ClipRRect(
                               borderRadius: BorderRadius.circular(16),
                               child: NetworkImageWidget(
                                 imageUrl: "${AppUrls.imageBaseUrl}${image}",
                               ),
                             ),
                           ),
                           10.horizontalSpace,
                           Text(
                             'Edit Profile Picture',
                             style: TextStyle(
                               fontSize: 15.sp,
                               fontWeight: FontWeight.w700,
                               color: MalakColors.textSecondary,
                             ),
                           ),
                         ],
                       )
                     else
                       Column(
                         children: [
                           Row(
                             children: [
                               Center(
                                 child: Image.asset(
                                   'assets/images/ic_image_picker.png',
                                   height: 80.h,
                                   width: 80.w,
                                   fit: BoxFit.contain,
                                 ),
                               ),
                               10.horizontalSpace,
                               Text(
                                 'Add Profile Picture',
                                 style: TextStyle(
                                   fontSize: 15.sp,
                                   fontWeight: FontWeight.w700,
                                   color: MalakColors.textSecondary,
                                 ),
                               ),
                             ],
                           ),
                           if (state.hasError) 10.verticalSpace,
                           Text(
                             state.errorText ?? "",
                             style: TextStyle(color: Colors.red.shade900),
                           ),
                         ],
                       ),
                   ],
                 );
               },
             ),
           );
         },
       );
}

class ImagePickerOptions extends StatelessWidget {
  const ImagePickerOptions({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Select source",
        style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w700),
      ),
      content: Wrap(
        children: [
          ListTile(
            title: Text("Camera", style: Theme.of(context).textTheme.titleMedium),
            leading: Icon(Icons.camera_alt, color: Colors.black),
            onTap: () {
              final picker = ImagePicker();
              picker.pickImage(source: ImageSource.camera, imageQuality: 70).then((value) {
                // ignore: use_build_context_synchronously
                Navigator.of(context).pop(value);
              });
            },
          ),
          const Divider(),
          ListTile(
            title: Text("Gallery", style: Theme.of(context).textTheme.titleMedium),
            leading: Icon(Icons.image, color: Colors.black),
            onTap: () {
              final picker = ImagePicker();
              picker.pickImage(source: ImageSource.gallery, imageQuality: 70).then((value) {
                // ignore: use_build_context_synchronously
                Navigator.of(context).pop(value);
              });
            },
          ),
        ],
      ),
    );
  }
}
