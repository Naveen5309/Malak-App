import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

extension ImageExtension on num {
  int cacheSize(BuildContext context) {
    return (this * MediaQuery.of(context).devicePixelRatio).round();
  }
}

class NetworkImageWidget extends StatelessWidget {
  final String imageUrl;
  final bool cacheImages;
  final BoxFit? fit;
  final double? height;
  final double? width;
  final Widget? errorWidget;
  final Color? backgroundColor;
  final double loadingWidgetSize;
  const NetworkImageWidget({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
    this.cacheImages = true,
    this.errorWidget,
    this.fit,
    this.backgroundColor,
    this.loadingWidgetSize = 38,
  });

  @override
  Widget build(BuildContext context) {
    // if (imageUrl.isEmpty || imageUrl == 'null') {
    //   return errorWidget ??
    //       Container(
    //         height: 48.h,
    //         width: 48.w,
    //         decoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle),
    //         // color: Colors.black,
    //         child: Center(
    //           child: SvgPicture.asset("assets/images/dummy_user.svg", height: 24.h, width: 24.w),
    //         ),
    //       );
    // }

    return LayoutBuilder(
      builder: (context, snapshot) {
        return Container(
          // padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // borderRadius: BorderRadius.circular(18),
          ),
          child: ClipOval(
            child: CachedNetworkImage(
              height: height ?? 48.h,
              width: width ?? 48.w,
              imageUrl: imageUrl,
              fit: fit ?? BoxFit.cover,
              memCacheWidth: cacheImages ? snapshot.maxWidth.cacheSize(context) : null,
              memCacheHeight: cacheImages ? snapshot.maxHeight.cacheSize(context) : null,
              maxWidthDiskCache: snapshot.maxWidth.cacheSize(context),
              maxHeightDiskCache: snapshot.maxHeight.cacheSize(context),
              errorWidget: (context, url, error) {
                return errorWidget ??
                    Container(
                      color: Colors.black,
                      child: Center(child: SvgPicture.asset("assets/images/dummy_user.svg")),
                    );
              },
              placeholder: (context, url) {
                return Container(
                  color: backgroundColor ?? Colors.white,
                  child: Center(
                    child: LoadingAnimationWidget.twistingDots(
                      size: loadingWidgetSize,
                      rightDotColor: Color(0xFF461C10),
                      leftDotColor: Color(0xFF461C10),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
