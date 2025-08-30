import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/features/auth_features/auth_state/auth_state.dart';
import 'package:malak/features/home_features/home_pages/view/bottombar.dart';
import 'package:malak/core/service/local_storage_service.dart';
import 'package:pinput/pinput.dart';
import 'package:malak/features/auth_features/auth_notifier.dart';
import 'package:malak/features/auth_features/pages/login_page/login_page.dart';

class VerifyOtp extends ConsumerStatefulWidget {
  final String countryCode;
  final String phoneNumber;

  const VerifyOtp({super.key, required this.countryCode, required this.phoneNumber});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends ConsumerState<VerifyOtp> {
  // final _otpFormKey = GlobalKey<FormState>();
  final FocusNode _otpFocusNode = FocusNode();
  final fKey = GlobalKey<FormState>();
  final TextEditingController _otpController = TextEditingController();
  @override
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     ref.read(authNotifierProvider.notifier).startTimer();
  //   });
  // }
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(authNotifierProvider.notifier).startTimer();
    });
    ref.listenManual(authNotifierProvider, (previous, next) {
      switch (next) {
        case AsyncData<AuthState?> data when data.value != null:
          final authdata = data.value;

          if (authdata?.authEvent == AuthEvent.verifyOtp) {
            final message = authdata?.response ?? 'verify otp successfully';
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 1),
              ),
            );
            ref.read(localStorageServiceProvider).setUserLoginSaved(true);
            // ref.read(authNotifierProvider.notifier).cancelTimer();
            context.navigateTo(BottomBar(initialIndex: 0));
          }
          case AsyncError error:
          //   Fluttertoast.showToast(
          //     msg: error.error.toString(),ss
          //     backgroundColor: Colors.red,
          //     textColor: Colors.white,
          //     toastLength: Toast.LENGTH_LONG,
          //   );
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.error.toString()),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 1),
            ),
          );
          break;
      }
      ;
    });
  }

  @override
  void dispose() {
    _otpController.dispose();
    _otpFocusNode.dispose();
    super.dispose();
  }

  PinTheme get defaultPinTheme => PinTheme(
    height: 56.h,
    width: 46.w,
    textStyle: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500, color: MalakColors.primary),
    decoration: BoxDecoration(
      color: const Color(0xFFEAF1F2),
      borderRadius: BorderRadius.circular(38),
      border: Border.all(color: Colors.transparent),
    ),
  );
  PinTheme get focusedPinTheme => defaultPinTheme.copyWith(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(38),
      border: Border.all(color: MalakColors.textSecondary),
    ),
  );

  PinTheme get errorPinTheme => defaultPinTheme.copyWith(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(38),
      border: Border.all(color: MalakColors.textSecondary),
    ),
  );

  void _handleResendOtp() async {
    final notifier = ref.read(authNotifierProvider.notifier);
    if (notifier.enableResend) {
      await notifier.resendOtp(widget.countryCode, widget.phoneNumber);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('OTP has been resent')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.only(left: 24),
          child: Form(
            key: fKey,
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
                            'Verify Phone Number',
                            style: TextStyle(
                              color: MalakColors.textPrimary,
                              fontSize: 40.sp,
                              fontWeight: FontWeight.w400,
                              height: 1,
                              letterSpacing: -2.40,
                            ),
                          ),
                          8.verticalSpace,
                          Text(
                            maxLines: 4,
                            'Please enter OTP sent to your phone number (+${widget.countryCode} ${widget.phoneNumber}) to complete your verification.',
                            style: TextStyle(
                              color: MalakColors.textOnSecondary,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              height: 1.30,
                              letterSpacing: -0.32,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Image.asset('assets/images/ic_wing.png', height: 214.sp),
                    ),
                  ],
                ),
                32.verticalSpace,
                Padding(
                  padding: EdgeInsets.only(right: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 325.w,
                        child: Pinput(
                          controller: _otpController,
                          pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                          focusNode: _otpFocusNode,
                          length: 6,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter otp first";
                            } else if (value.length < 6) {
                              return "OTP can't be less than 6 digits";
                            }
                            return null;
                          },
                          // validator: (val) {
                          //   final validate = ref.read(validatorsProvider);
                          //   final isValid = validate.validateOtp(val);
                          //   return isValid == null ? null : '';
                          // },
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          keyboardType: TextInputType.number,
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: focusedPinTheme,
                          errorPinTheme: errorPinTheme,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          cursor: Container(height: 17.h, width: 1, color: MalakColors.primary),
                          showCursor: true,
                          onCompleted: (pin) {
                            // ref.read(authNotifierProvider.notifier).updateOtp(pin);
                          },
                          onChanged: (pin) {
                            ref.read(authNotifierProvider.notifier).updateOtp(pin);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                40.verticalSpace,
                Padding(
                  padding: const EdgeInsets.only(right: 24),
                  child: PrimaryButton(
                    isLoading: ref.watch(authNotifierProvider).isLoading,
                    title: 'Verify',
                    onClick: () async {
                      if (fKey.currentState!.validate()) {
                        fKey.currentState!.save();
                        await ref
                            .read(authNotifierProvider.notifier)
                            .verifyOtp(widget.countryCode, widget.phoneNumber, _otpController.text);
                      }
                      // if (_otpFormKey.currentState?.validate() != true) {
                      //   //   ScaffoldMessenger.of(
                      //   //     context,
                      //   //   ).showSnackBar(const SnackBar(content: Text('Please enter a valid OTP')));
                      //   //   return;
                      //   await ref
                      //       .read(authNotifierProvider.notifier)
                      //       .verifyOtp(widget.countryCode, widget.phoneNumber, _otpController.text);
                      // }
                    },
                  ),
                ),
                40.verticalSpace,
                TextButton(
                  onPressed: () {
                    context.navigateAndReplace(LoginPage());
                  },
                  child: Text(
                    'Change phone number',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: MalakColors.textSecondary,
                      fontFamily: 'Josefin Sans',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomSheet: Container(
          height: 88.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Color(0xFFEAF1F2),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Center(
            child: Consumer(
              builder: (context, ref, _) {
                final authState = ref.watch(authNotifierProvider);
                final notifier = ref.read(authNotifierProvider.notifier);

                int seconds = notifier.secondsRemaining;
                bool enableResend = notifier.enableResend;
                return GestureDetector(
                  onTap: enableResend && !authState.isRefreshing ? _handleResendOtp : null,
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF57767F),
                      ),
                      children: [
                        const TextSpan(text: 'No code? Request a new one in  '),
                        if (authState.isRefreshing)
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: EdgeInsets.only(left: 8.w),
                              child: LoadingAnimationWidget.twistingDots(
                                size: 24,
                                rightDotColor: Colors.white,
                                leftDotColor: Theme.of(context).primaryColor,
                              ),
                            ),
                          )
                        else if (enableResend)
                          TextSpan(
                            text: 'Resend OTP',
                            style: TextStyle(
                              color: const Color(0xFF003D4F),
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                            ),
                          )
                        else
                          TextSpan(
                            text: '${seconds.toString().padLeft(2, '0')} sec',
                            style: TextStyle(
                              color: const Color(0xFF003D4F),
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
            // child: Text.rich(
            //   TextSpan(
            //     children: [
            //       TextSpan(
            //         text: 'No code? Request a new one in ',
            //         style: TextStyle(
            //           color: const Color(0xFF57767F),
            //           fontSize: 14.sp,
            //           fontWeight: FontWeight.w400,
            //         ),
            //       ),
            //         final seconds = loginState is UpdateTimer
            //                         ? loginState.secondsRemaining
            //                         : notifier.secondsRemaining;
            //       TextSpan(
            //         text:  ' (00:${seconds.toString().padLeft(2, '0')})',
            //         style: TextStyle(
            //           color: const Color(0xFF003D4F),
            //           fontSize: 14.sp,
            //           fontWeight: FontWeight.w700,
            //           decoration: TextDecoration.underline,
            //         ),
            //       ),
            //     ],
            //   ),
            //   textAlign: TextAlign.center,
            // ),
          ),
        ),
      ),
    );
  }
}
