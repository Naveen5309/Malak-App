import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/network_image.dart';
import 'package:malak/core/utils/showbottomsheet.dart';
import 'package:malak/features/home_features/profile/view/edit_profile.dart';
import 'package:malak/features/home_features/profile/view/notification_page.dart';
import 'package:malak/features/home_features/profile/view/settings.dart';
import 'package:malak/features/home_features/profile/notifier/provider/get_profile.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(getProfileProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(getProfileProvider);
          },
          child: AsyncWidget(
            onRetry: () {
              ref.invalidate(getProfileProvider);
            },
            value: profile,
            data: (data) {
              final profileData = data.data;
              return Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height / 2.2,
                    decoration: BoxDecoration(gradient: MalakColors.primaryGradient),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          64.verticalSpace,
                          Row(
                            children: [
                              Text(
                                'My Profile',
                                style: TextStyle(
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w700,
                                  color: MalakColors.primary,
                                  letterSpacing: -1.44,
                                ),
                              ),
                              138.horizontalSpace,
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      ShowBottomDynamicSheet().showDynamicBottomSheet(
                                        context,
                                        NotificationPage(),
                                      );
                                    },
                                    child: Image.asset(
                                      'assets/images/ic_notification.png',
                                      height: 24,
                                      width: 24,
                                    ),
                                  ),
                                  22.horizontalSpace,
                                  InkWell(
                                    onTap: () {
                                      ShowBottomDynamicSheet().showDynamicBottomSheet(
                                        context,
                                        SettingsPage(),
                                      );
                                    },
                                    child: Image.asset(
                                      'assets/images/ic_setting.png',
                                      height: 24,
                                      width: 24,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          28.verticalSpace,
                          Container(
                            height: 100.h,
                            width: 100.w,
                            decoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle),
                            child: ClipRRect(
                              child:
                                  profileData?.profilePicture != null
                                      ? NetworkImageWidget(
                                        height: 100.h,
                                        width: 100.w,
                                        imageUrl:
                                            "${AppUrls.imageBaseUrl}${profileData?.profilePicture}",
                                        fit: BoxFit.cover,
                                        loadingWidgetSize: 38,
                                      )
                                      : Container(
                                        height: 100.h,
                                        width: 100.w,
                                        decoration: BoxDecoration(
                                          color: Colors.black,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(18.0),
                                          child: SvgPicture.asset(
                                            "assets/images/dummy_user.svg",
                                            height: 80.h,
                                            width: 80.w,
                                          ),
                                        ),
                                      ),
                            ),
                          ),
                          16.verticalSpace,
                          Text(
                            profileData!.name ?? '',
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: MalakColors.primary,
                            ),
                          ),
                          12.verticalSpace,
                          SizedBox(
                            width: 150.w,
                            height: 35.h,
                            child: ElevatedButton(
                              onPressed: () {
                                context.navigateTo(EditProfile());
                              },
                              child: Row(
                                children: [
                                  Image.asset(
                                    'assets/images/ic_edit.png',
                                    height: 12.h,
                                    width: 12.w,
                                  ),
                                  6.horizontalSpace,
                                  Text(
                                    'Edit Profile',
                                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    transform: Matrix4.translationValues(0.0, -30.0, 0.0),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        32.verticalSpace,
                        Text(
                          'Account Info',
                          style: TextStyle(
                            fontSize: 40.sp,
                            fontWeight: FontWeight.w400,
                            color: MalakColors.primary,
                          ),
                        ),
                        24.verticalSpace,
                        Text(
                          'Phone number',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: MalakColors.textOnSecondary,
                          ),
                        ),

                        Text(
                          "+${profileData.countryCode } ${profileData.phone}",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w400,
                            color: MalakColors.primary,
                          ),
                        ),
                        32.verticalSpace,
                        Text(
                          'Email address',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: MalakColors.textOnSecondary,
                          ),
                        ),
                        Text(
                          profileData.email ?? '',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w400,
                            color: MalakColors.primary,
                          ),
                        ),
                        32.verticalSpace,
                        Text(
                          'Address',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: MalakColors.textOnSecondary,
                          ),
                        ),
                        Text(
                          profileData.address ?? '',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w400,
                            color: MalakColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  160.verticalSpace,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
