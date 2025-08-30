import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/showbottomsheet.dart';
import 'package:malak/features/auth_features/pages/login_page/login_page.dart';
import 'package:malak/features/auth_features/pages/signup_page/provider/sign_up_provider.dart';
import 'package:malak/features/home_features/contacts/model/create_group_notifier.dart';
import 'package:malak/features/home_features/profile/view/block_users.dart';
import 'package:malak/features/home_features/profile/view/privacy_policy.dart';
import 'package:malak/features/home_features/profile/notifier/provider/update_notification.dart';
import 'package:malak/features/home_features/contacts/state/create_group.dart';
import 'package:malak/core/service/local_storage_service.dart';

final switchToggleProvider = StateProvider<bool>((ref) => false);

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userDetail = ref.read(localStorageServiceProvider).getUserDetails();
      final isNotificationEnabled = userDetail?.isNotificationsEnabled == 1;
      ref.read(switchToggleProvider.notifier).state = isNotificationEnabled;
      ref.listenManual(createGroupNotifierProvider, (previous, next) {
        if (!mounted) return;
        switch (next) {
          case AsyncData<CreateGroupState?> data when data.value != null:
            final groupData = data.value;
            if (groupData?.groupEvent == CreateGroupStateEvent.logout) {
              final message = groupData?.response ?? 'logout successfully';
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 1),
                ),
              );
              ref.read(localStorageServiceProvider).clearSesion();
              context.navigateAndRemoveUntil(LoginPage());
              final notifier = ref.read(signupFormProvider.notifier);
              notifier.resetForm();
            }
          case AsyncError error:
            Fluttertoast.showToast(
              msg: error.error.toString(),
              backgroundColor: Colors.red,
              textColor: Colors.white,
              toastLength: Toast.LENGTH_LONG,
            );
            break;
        }
        ;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final switchToggle = ref.watch(switchToggleProvider);
    return SingleChildScrollView(
      child: Column(
        children: [
          24.verticalSpace,
          Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    textAlign: TextAlign.center,
                    'Settings',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      color: MalakColors.primary,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Padding(
                    padding: EdgeInsets.only(right: 14),
                    child: Image.asset(
                      'assets/images/ic_cross.png',
                      height: 14.h,
                      width: 14.w,
                    ),
                  ),
                ),
              ),
            ],
          ),
          24.verticalSpace,
          Divider(color: Color(0xFFE8E6EA), thickness: 1),
          SettingWidget(
            onTap: () {
              // ref.read(updateNotificationProvider(switchToggle ? 1 : 0));
            },
            iconPath: 'assets/images/ic_notification-2.png',
            title: 'Push Notifications',
            switchValue: switchToggle,
            onSwitchChanged: (newValue) {
              setState(() {
                ref.read(switchToggleProvider.notifier).state = newValue;
                ref.read(updateNotificationProvider(newValue ? 1 : 0));
              });
              print('Switch toggled: $switchToggle');
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Divider(color: Color(0xFFE8E6EA), thickness: 1),
          ),
          SettingWidget(
            onTap: () {
              ShowBottomDynamicSheet().showDynamicBottomSheet(
                context,
                BlockUsers(),
              );
            },
            iconPath: 'assets/images/ic_user1.png',
            title: ' Block Users',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Divider(color: Color(0xFFE8E6EA), thickness: 1),
          ),
          // SettingWidget(
          //   onTap: () {},
          //   iconPath: 'assets/images/ic_flag1.png',
          //   title: ' Report Users',
          // ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 24),
          //   child: Divider(color: Color(0xFFE8E6EA), thickness: 1),
          // ),
          // SettingWidget(
          //   onTap: () {
          //     ShowBottomDynamicSheet().showDynamicBottomSheet(
          //       context,
          //       ChangePassword(),
          //     );
          //   },
          //   iconPath: 'assets/images/ic_lock-3.png',
          //   title: 'Change Password',
          // ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 24),
          //   child: Divider(color: Color(0xFFE8E6EA), thickness: 1),
          // ),
          SettingWidget(
            onTap: () {
              ShowBottomDynamicSheet().showDynamicBottomSheet(
                context,
                PrivacyPolicy(),
              );
            },
            iconPath: 'assets/images/ic_document-text-3.png',
            title: 'Privacy Policy',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Divider(color: Color(0xFFE8E6EA), thickness: 1),
          ),
          SettingWidget(
            onTap: () {},
            iconPath: 'assets/images/ic_document-text-3.png',
            title: 'Terms of Services',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Divider(color: Color(0xFFE8E6EA), thickness: 1),
          ),
          SettingWidget(
            onTap: () async {
              ref.read(createGroupNotifierProvider.notifier).logout();
            },
            iconPath: 'assets/images/ic_logout-2.png',
            title: 'Logout',
            textColor: MalakColors.textSecondary,
            isLoading: ref.watch(createGroupNotifierProvider).isLoading,
          ),
        ],
      ),
    );
  }
}

class SettingWidget extends StatelessWidget {
  final String iconPath;
  final String title;
  final VoidCallback? onTap;
  final bool? switchValue;
  final ValueChanged<bool>? onSwitchChanged;
  final Widget? trailing;
  final Color? textColor;
  final bool isLoading;

  const SettingWidget({
    super.key,
    required this.iconPath,
    required this.title,
    this.onTap,
    this.switchValue,
    this.onSwitchChanged,
    this.trailing,
    this.textColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget? finalTrailing;
    // if (trailing != null) {
    //   finalTrailing = trailing;
    // } else if (switchValue != null && onSwitchChanged != null) {
    //   finalTrailing = CupertinoSwitch(value: switchValue!, onChanged: onSwitchChanged);
    // }
    if (isLoading) {
      finalTrailing = SizedBox(
        width: 16.w,
        height: 16.h,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: MalakColors.primary,
        ),
      );
    } else if (trailing != null) {
      finalTrailing = trailing;
    } else if (switchValue != null && onSwitchChanged != null) {
      finalTrailing = CupertinoSwitch(
        value: switchValue!,
        onChanged: onSwitchChanged,
      );
    }

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.asset(iconPath, width: 24.w, height: 24.h),
                SizedBox(width: 12.w),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: textColor ?? MalakColors.primary,
                  ),
                ),
              ],
            ),
            if (finalTrailing != null) finalTrailing,
          ],
        ),
      ),
    );
  }
}
