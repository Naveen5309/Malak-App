import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:malak/core/utils/navigation.dart';

class CameraBottomSheetView extends StatelessWidget {
  const CameraBottomSheetView({super.key, required this.onGetImage, required this.title});

  final Function(CroppedFile value) onGetImage;
  final String title;

  /// used to get the image .
  static Future<CroppedFile?> getImage({int source = 1}) async {
    CroppedFile? croppedFile;
    final picker = ImagePicker();

    final pickedFile = await picker.pickImage(
      source: source == 1 ? ImageSource.camera : ImageSource.gallery,
      imageQuality: 100,
    );

    if (pickedFile != null) {
      final image = File(pickedFile.path);

      croppedFile = await ImageCropper().cropImage(
        compressQuality: 40,
        sourcePath: image.path,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Cropper',
            initAspectRatio: CropAspectRatioPreset.original,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
            lockAspectRatio: false,
          ),
          IOSUiSettings(
            title: 'Cropper',
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
          ),
        ],
      );
    }

    return croppedFile;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 20.sp,
      children: [
        SizedBox(height: 0.sp),
        Align(
          alignment: Alignment.center,
          child: Text(title, textAlign: TextAlign.center, style: TextStyle(fontSize: 23.sp)),
        ),
        SizedBox(height: 0.sp),
        InkWell(
          onTap: () async {
            context.pop();
            await getImage().then((v) {
              if (v != null) {
                onGetImage(v);
              }
            });
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 18.sp,
                children: [
                  Container(
                    padding: EdgeInsets.all(10.sp),
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.orange),
                    child: Icon(Icons.camera),
                  ),
                  Text("takePhoto", textAlign: TextAlign.center, style: TextStyle()),
                ],
              ),
              Icon(Icons.arrow_forward_ios_rounded, size: 14.sp),
            ],
          ),
        ),
        InkWell(
          onTap: () async {
            context.pop();
            await getImage(source: 2).then((v) {
              if (v != null) {
                onGetImage(v);
              }
            });
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 18.sp,
                children: [
                  Container(
                    padding: EdgeInsets.all(10.sp),
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.orange),
                    child: Icon(Icons.browse_gallery),
                  ),
                  Text(
                    "uploadFromGallery",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      // color: context.textTheme.labelMedium?.color
                      //     ?.withValues(alpha: .50),
                    ),
                  ),
                ],
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                // color: context.textTheme.labelMedium?.color
                //     ?.withValues(alpha: .30),
                size: 15.sp,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
