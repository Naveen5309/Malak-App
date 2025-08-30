import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/validator.dart';
import 'package:malak/features/auth_features/auth_notifier.dart';
import 'package:malak/features/auth_features/auth_state/auth_state.dart';
import 'package:malak/features/auth_features/pages/login_page/verify_otp.dart';
import 'package:malak/features/auth_features/pages/signup_page/signup_page.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  Country? selectedCountry;
  Country _selectedCountry = Country.parse("US");

  final _formKey = GlobalKey<FormState>();
  String? phone;

  @override
  void initState() {
    super.initState();
    ref.listenManual(authNotifierProvider, (previous, next) {
      switch (next) {
        case AsyncData<AuthState?> data when data.value != null:
          final authdata = data.value;
          if (authdata?.authEvent == AuthEvent.login) {
            final message = authdata?.response ?? 'OTP sent successfully';

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 1),
              ),
            );
        
            context.navigateAndReplace(
              VerifyOtp(
                countryCode: (selectedCountry?.phoneCode ?? _selectedCountry.phoneCode),
                phoneNumber: phone ?? '',
              ),
            );
            return;
          }
          if (authdata?.authEvent == AuthEvent.signUp) {
            final message = authdata?.response ?? 'OTP sent successfully';
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 1),
              ),
            );
            context.navigateAndReplace(
              VerifyOtp(
                countryCode: authdata!.countryCode ?? '',
                phoneNumber: authdata.phone ?? '',
              ),
            );

            return;
          }
        // if (authdata?.authEvent == AuthEvent.updateProfile) {
        //   final message = authdata?.response ?? 'Profile updated successfully';

        //   ScaffoldMessenger.of(context).showSnackBar(
        //     SnackBar(
        //       content: Text(message),
        //       backgroundColor: Colors.green,
        //       duration: Duration(seconds: 1),
        //     ),
        //   );
        //   ref.invalidate(getProfileProvider);
        //   context.pop();
        // }

        // if (authdata?.authEvent == AuthEvent.verifyOtp) {
        //   final message = authdata?.response ?? 'verify otp successfully';

        //   ScaffoldMessenger.of(context).showSnackBar(
        //     SnackBar(
        //       content: Text(message),
        //       backgroundColor: Colors.green,
        //       duration: Duration(seconds: 1),
        //     ),
        //   );
        //   ref.read(localStorageServiceProvider).setUserLoginSaved(true);
        //   context.navigateTo(BottomBar(initialIndex: 0));
        // }
        case AsyncError error:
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
  Widget build(BuildContext context) {
    final validate = ref.watch(validatorsProvider);
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.only(left: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              68.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset('assets/images/ic_splash2.png', width: 46.sp, height: 56.sp),
                        20.verticalSpace,
                        Text(
                          'Hello, \nLogin to your account',
                          maxLines: 3,
                          style: TextStyle(
                            color: MalakColors.textPrimary,
                            fontSize: 40.sp,
                            fontWeight: FontWeight.w400,
                            height: 1,
                            letterSpacing: -2.40,
                          ),
                        ),
                        Text(
                          maxLines: 3,
                          'Enter your credentials to access your account.',
                          style: TextStyle(
                            color: MalakColors.textOnSecondary,
                            fontSize: 16.sp,
                            fontFamily: 'Josefin Sans',
                            fontWeight: FontWeight.w400,
                            height: 1.30,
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
              Form(
                key: _formKey,
                child: Padding(
                  padding: const EdgeInsets.only(right: 22),
                  child: TextFormField(
                    onChanged: (value) => phone = value,
                    validator: (value) => validate.validatePhone(value),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    style: TextStyle(fontSize: 20.sp, color: MalakColors.primary),
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      hintText: 'Your number',
                      hintStyle: TextStyle(
                        color: Color(0xFFA9C3CC),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.40,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                        borderRadius: BorderRadius.all(Radius.circular(38)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                        borderRadius: BorderRadius.all(Radius.circular(38)),
                      ),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 2),
                        child: Container(
                          padding: EdgeInsets.all(5),
                          height: 48,
                          width: 105.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            color: Color(0xFFEAF1F2),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: () {
                                  showCountryPicker(
                                    context: context,
                                    exclude: <String>['KN', 'MF'],
                                    favorite: <String>['US'],
                                    showPhoneCode: true,
                                    onSelect: (Country country) {
                                      setState(() {
                                        selectedCountry = country;
                                      });
                                    },
                                    moveAlongWithKeyboard: false,
                                    countryListTheme: CountryListThemeData(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(40.0),
                                        topRight: Radius.circular(40.0),
                                      ),
                                      inputDecoration: InputDecoration(
                                        labelText: 'Search',
                                        hintText: 'Start typing to search',
                                        prefixIcon: const Icon(Icons.search),
                                        border: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: const Color(0xFF8C98A8).withValues(alpha: 0.2),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                icon:
                                    selectedCountry != null
                                        ? Text(
                                          '${selectedCountry!.flagEmoji} +${selectedCountry!.phoneCode}',
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            color: MalakColors.textPrimary,
                                          ),
                                        )
                                        : Text(
                                          '${_selectedCountry.flagEmoji} +${_selectedCountry.phoneCode}',
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            color: MalakColors.textPrimary,
                                          ),
                                        ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 11, top: 5),
                                child: Image.asset(
                                  'assets/images/ic_vector.png',
                                  width: 10,
                                  height: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              32.verticalSpace,
              Padding(
                padding: EdgeInsets.only(right: 24),
                child: PrimaryButton(
                  isLoading: ref.watch(authNotifierProvider).isLoading,
                  title: 'Continue',
                  onClick: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      ref
                          .read(authNotifierProvider.notifier)
                          .login(
                            (selectedCountry?.phoneCode ?? _selectedCountry.phoneCode),
                            phone!,
                          );
                    }
                  },
                ),
              ),
              24.verticalSpace,
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 34),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "By submitting, I accept Malak's ",
                        style: TextStyle(
                          color: const Color(0xFF57767F),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextSpan(
                        text: 'Terms of use',
                        style: TextStyle(
                          color: const Color(0xFF003D4F),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      TextSpan(
                        text: ' & ',
                        style: TextStyle(
                          color: const Color(0xFF57767F),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextSpan(
                        text: 'Privacy Policy.',
                        style: TextStyle(
                          color: const Color(0xFF003D4F),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              48.verticalSpace,
            ],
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
          child: InkWell(
            onTap: () {
              context.navigateTo(SignupPage());
            },
            child: Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Don’t have an account? ',
                      style: TextStyle(
                        color: const Color(0xFF57767F),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: 'Register Now',
                      style: TextStyle(
                        color: const Color(0xFF003D4F),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
