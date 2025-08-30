import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/custom_text_feild.dart';
import 'package:malak/core/utils/image_picker.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/validator.dart';
import 'package:malak/features/auth_features/auth_notifier.dart';
import 'package:malak/features/auth_features/auth_state/auth_state.dart';
import 'package:malak/features/auth_features/pages/signup_page/provider/sign_up_provider.dart';
import 'package:malak/features/auth_features/pages/signup_page/provider/sign_up_state.dart';
import 'package:malak/features/auth_features/provider/email_notifier.dart';
import 'package:malak/features/auth_features/provider/phone_notifier.dart';
import 'package:malak/features/home_features/profile/notifier/provider/get_profile.dart';
import 'package:intl_phone_field/countries.dart';

class EditProfile extends ConsumerStatefulWidget {
  EditProfile({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EditProfileState();
}

class _EditProfileState extends ConsumerState<EditProfile> {
  final _formsKey = GlobalKey<FormState>();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // Future.microtask(() {
    //   ref.read(signupFormProvider.notifier).updateCountry(_selectedCountry.phoneCode);
    // });
    ref.listenManual(authNotifierProvider, (previous, next) {
      switch (next) {
        case AsyncData<AuthState?> data when data.value != null:
          final authdata = data.value;

          if (authdata?.authEvent == AuthEvent.updateProfile) {
            final message = authdata?.response ?? 'Profile updated successfully';

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 1),
              ),
            );
            ref.invalidate(getProfileProvider);
            context.pop();
          
          }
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

  // String _getFlagEmojiFromCountryCode(int countryCode) {
  //   if (countryCode == null) return '🇺🇸'; // Default to US flag

  //   try {
  //     final country = Country.parse(countryCode.toString());
  //     return country.flagEmoji;
  //   } catch (e) {
  //     // If parsing fails, return US flag as fallback
  //     return '🇺🇸';
  //   }
  // }

  // /// Helper method to safely get phone code from country code
  // String _getPhoneCodeFromCountryCode(int countryCode) {
  //   if (countryCode == null) return '1'; // Default to US phone code

  //   try {
  //     final country = Country.parse(countryCode.toString());
  //     return country.phoneCode;
  //   } catch (e) {
  //     // If parsing fails, return US phone code as fallback
  //     return '1';
  //   }
  // }

  final List<String> usStates = [
    "Alabama",
    "Alaska",
    "Arizona",
    "Arkansas",
    "California",
    "Colorado",
    "Connecticut",
    "Delaware",
    "Florida",
    "Georgia",
    "Hawaii",
    "Idaho",
    "Illinois",
    "Indiana",
    "Iowa",
    "Kansas",
    "Kentucky",
    "Louisiana",
    "Maine",
    "Maryland",
    "Massachusetts",
    "Michigan",
    "Minnesota",
    "Mississippi",
    "Missouri",
    "Montana",
    "Nebraska",
    "Nevada",
    "New Hampshire",
    "New Jersey",
    "New Mexico",
    "New York",
    "North Carolina",
    "North Dakota",
    "Ohio",
    "Oklahoma",
    "Oregon",
    "Pennsylvania",
    "Rhode Island",
    "South Carolina",
    "South Dakota",
    "Tennessee",
    "Texas",
    "Utah",
    "Vermont",
    "Virginia",
    "Washington",
    "West Virginia",
    "Wisconsin",
    "Wyoming",
  ];
  final List<String> defaultUSCities = [
    'New York',
    'Los Angeles',
    'Chicago',
    'Houston',
    'Phoenix',
    'Philadelphia',
    'San Antonio',
    'San Diego',
    'Dallas',
    'San Jose',
    'Austin',
    'Jacksonville',
    'Fort Worth',
    'Columbus',
    'Charlotte',
    'San Francisco',
    'Indianapolis',
    'Seattle',
    'Denver',
    'Washington',
  ];
  @override
  Widget build(BuildContext context) {
    final emailState = ref.watch(emailNotifierProvider);
    final phoneState = ref.watch(phoneNotifierProvider);
    // final form = ref.watch(signupFormProvider);
    final notifier = ref.read(signupFormProvider.notifier);
    final validate = ref.watch(validatorsProvider);
    final profile = ref.watch(getProfileProvider);
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.only(left: 24),
          child: Form(
            key: _formsKey,
            child: AsyncWidget(
              value: profile,
              data: (data) {
                final profileData = data.data;
                // if (selectCountry == null && profileData?.countryCode != null) {
                //   final parsedCountry = Country.tryParse(profileData!.countryCode!.toString());
                //   if (parsedCountry != null) {
                //     _selectedCountry = parsedCountry;
                //     selectCountry = parsedCountry;
                //     notifier.updateCountry(parsedCountry.phoneCode);
                //   }
                // }
                return Column(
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
                                'Edit the Account',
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
                                  ImagePickerForm(
                                    image: profileData!.profilePicture,
                                    context: context,
                                    onSaved: (val) {
                                      if (val != null) {
                                        notifier.updateProfilePicture(val.path);
                                      }
                                    },
                                  ),
                                ],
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
                    24.verticalSpace,
                    Padding(
                      padding: EdgeInsets.only(right: 24),
                      child: Column(
                        children: [
                          CustomTextField(
                            initialValue: profileData.name,
                            hintText: 'Full name',
                            validator: (val) => validate.validateName(val),
                            onChanged: notifier.updateName,
                          ),
                          12.verticalSpace,
                          CustomTextField(
                            initialValue: profileData.email,
                            hintText: 'Email address',
                            suffix:
                                emailState is AsyncLoading
                                    ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: MalakColors.primary,
                                        backgroundColor: Colors.white,
                                      ),
                                    )
                                    : emailState is AsyncError
                                    ? Icon(Icons.error, color: Colors.red)
                                    : emailState is AsyncData
                                    ? Icon(Icons.check_circle, color: MalakColors.primary)
                                    : SizedBox(),

                            onChanged: (value) async {
                              notifier.updateEmail(value);

                              if (_debounce?.isActive ?? false) _debounce!.cancel();

                              _debounce = Timer(Duration(seconds: 2), () async {
                                ref.read(emailNotifierProvider.notifier).isEmailChecked(value);
                              });
                            },
                            keyboardType: TextInputType.emailAddress,
                          ),
                          12.verticalSpace,
                          SizedBox(
                            height: 57.h,
                            child: IntlPhoneField(
                              enabled: false,
                              readOnly: true,
                              cursorColor: Colors.black,
                              onChanged: (value) {
                                notifier.updatePhone(value.number);
                                notifier.updateCountry(value.countryCode);
                                if (_debounce?.isActive ?? false) _debounce!.cancel();
                                _debounce = Timer(Duration(seconds: 2), () async {
                                  ref
                                      .read(phoneNotifierProvider.notifier)
                                      .isPhoneCheck(value.number, value.countryCode);
                                });
                              },
                              style: TextStyle(
                                color: MalakColors.primary,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500,
                              ),

                              // initialCountryCode:
                              //     countries
                              //         .firstWhere(
                              //           (country) =>
                              //               country.dialCode == profileData.countryCode.toString(),
                              //           // orElse: () => countries.first,
                              //         )
                              //         .toString(),
                              initialCountryCode:
                                  profileData.countryCode == 1
                                      ? 'US'
                                      : countries
                                          .firstWhere(
                                            (country) =>
                                                country.dialCode ==
                                                profileData.countryCode.toString(),
                                            orElse: () => countries.first,
                                          )
                                          .code,
                              // countries
                              //     .firstWhere(
                              //       (country) =>
                              //           country.dialCode == profileData.countryCode.toString(),
                              //       orElse: () => countries.first,
                              //     )
                              //     .code,
                              initialValue: profileData.phone ?? "",

                              decoration: InputDecoration(
                                hintText: 'Phone number',
                                hintStyle: TextStyle(
                                  color: MalakColors.textOnPrimary,
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                counterText: '',
                                fillColor: MalakColors.filledColor,
                                filled: true,
                                // prefix: Padding(
                                //   padding: const EdgeInsets.only(right: 11),
                                //   child: Image.asset(
                                //     'assets/images/ic_vector.png',
                                //     width: 10,
                                //     height: 12,
                                //   ),
                                // ),
                                suffix:
                                    phoneState is AsyncLoading
                                        ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: MalakColors.primary,
                                            backgroundColor: Colors.white,
                                          ),
                                        )
                                        : phoneState is AsyncError
                                        ? Icon(Icons.error, color: Colors.red)
                                        : phoneState is AsyncData
                                        ? Icon(Icons.check_circle, color: MalakColors.primary)
                                        : SizedBox(),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 12.h,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: BorderSide.none,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: BorderSide.none,
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                              ),
                              dropdownTextStyle: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500,
                                color: MalakColors.primary,
                              ),
                              flagsButtonPadding: EdgeInsets.symmetric(horizontal: 10.w),
                              dropdownIconPosition: IconPosition.trailing,
                            ),
                          ),
                          12.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                height: 80.h,
                                width: 158.w,
                                child: CustomDropDown(
                                  initialValue: profileData.state,
                                  title: 'State',
                                  cities: usStates,
                                  onChanged: (value) {
                                    notifier.updateState(value);
                                    ref.read(selectedStateProvider.notifier).state = value;
                                    ref
                                        .read(signupFormProvider.notifier)
                                        .filterCitiesByState(value);
                                    ref.read(selectedCityProvider.notifier).state = null;
                                  },
                                ),
                              ),
                              4.horizontalSpace,
                              SizedBox(
                                height: 80.h,
                                width: 158.w,
                                child: CustomDropDown(
                                  title: 'City',
                                  cities:
                                      notifier.filteredCities.isNotEmpty
                                          ? notifier.filteredCities
                                          : defaultUSCities,
                                  initialValue: profileData.city,
                                  onChanged: (value) {
                                    notifier.updateCity(value);
                                    ref.read(selectedCityProvider.notifier).state = value;
                                  },
                                ),
                              ),
                            ],
                          ),
                          CustomTextField(
                            initialValue: profileData.address,
                            hintText: 'Full Address',
                            onChanged: notifier.updateAddress,
                          ),
                        ],
                      ),
                    ),
                    24.verticalSpace,
                    Padding(
                      padding: EdgeInsets.only(right: 24, bottom: 24),
                      child: PrimaryButton(
                        isLoading: ref.watch(authNotifierProvider).isLoading,
                        title: 'Save',
                        onClick: () {
                          if (_formsKey.currentState!.validate()) {
                            _formsKey.currentState?.save();

                            ref.read(authNotifierProvider.notifier).updateProfile();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Please fill required feilds'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                      ),
                    ),

                    45.verticalSpace,
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  //   Widget _buildPhonePrefixWidget(SignupFormNotifier notifier, profileData) {
  //     final fallbackCountryCode = profileData.countryCode ?? 'US';
  //     final country = selectCountry ?? Country.tryParse(fallbackCountryCode.toString());
  //     return Padding(
  //       padding: const EdgeInsets.only(left: 8),
  //       child: Container(
  //         padding: EdgeInsets.all(5),
  //         height: 48,
  //         width: 108.w,
  //         decoration: BoxDecoration(
  //           borderRadius: BorderRadius.circular(24),
  //           color: Color(0xFFEAF1F2),
  //         ),
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             IconButton(
  //               onPressed: () {
  //                 showCountryPicker(
  //                   context: context,
  //                   exclude: <String>[],
  //                   favorite: <String>['US'],
  //                   showPhoneCode: true,
  //                   onSelect: (Country country) {
  //                     notifier.updateCountry(country.phoneCode);
  //                     setState(() {
  //                       if (selectCountry == null) {
  //                         _selectedCountry = country;
  //                       }
  //                       selectCountry = country;
  //                     });
  //                   },
  //                   moveAlongWithKeyboard: false,
  //                   countryListTheme: CountryListThemeData(
  //                     borderRadius: BorderRadius.only(
  //                       topLeft: Radius.circular(40.0),
  //                       topRight: Radius.circular(40.0),
  //                     ),
  //                     inputDecoration: InputDecoration(
  //                       labelText: 'Search',
  //                       hintText: 'Start typing to search',
  //                       prefixIcon: const Icon(Icons.search),
  //                       border: OutlineInputBorder(
  //                         borderSide: BorderSide(color: Color(0xFF8C98A8).withValues(alpha: 0.2)),
  //                       ),
  //                     ),
  //                   ),
  //                 );
  //               },
  //               icon: Text(
  //                 country != null
  //                     ? '${country.flagEmoji} +${country.phoneCode}'
  //                     : '+ ${profileData.countryCode} ',
  //                 // : '${_selectedCountry.flagEmoji} +${_selectedCountry.phoneCode}',
  //                 style: TextStyle(fontSize: 16.sp, color: MalakColors.textPrimary),
  //               ),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.only(right: 11, top: 5),
  //               child: Image.asset('assets/images/ic_vector.png', width: 10, height: 12),
  //             ),
  //           ],
  //         ),
  //       ),
  //     );
  //   }
  // }
}

class CustomDropDown extends StatefulWidget {
  final String title;
  final List<String> cities;
  final String? initialValue;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;

  const CustomDropDown({
    super.key,
    required this.title,
    required this.cities,
    this.initialValue,
    this.validator,
    this.onChanged,
  });

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  String? selectedCity;

  @override
  void initState() {
    super.initState();
    _updateSelectedValue();
  }

  @override
  void didUpdateWidget(covariant CustomDropDown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_listsEqual(oldWidget.cities, widget.cities)) {
      _updateSelectedValue();
    }
  }

  void _updateSelectedValue() {
    final uniqueCities = widget.cities.toSet().toList();

    if (widget.initialValue != null && uniqueCities.contains(widget.initialValue)) {
      selectedCity = widget.initialValue;
    } else if (selectedCity != null && !uniqueCities.contains(selectedCity)) {
      setState(() {
        selectedCity = null;
      });
    }
  }

  bool _listsEqual(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    return a.toSet().difference(b.toSet()).isEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final uniqueCities = widget.cities.toSet().toList();

    return DropdownButtonFormField<String>(
      value: selectedCity,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      hint: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Text(
          widget.title,
          style: TextStyle(
            color: MalakColors.primary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      icon: Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Image.asset('assets/images/ic_vector.png', height: 12.h, width: 12.w),
      ),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 18.h),
        fillColor: MalakColors.filledColor,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      items:
          uniqueCities.map((city) {
            return DropdownMenuItem(
              value: city,
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  city,
                  style: TextStyle(
                    color: MalakColors.primary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
      validator: widget.validator,
      onChanged: (value) {
        setState(() {
          selectedCity = value;
        });
        if (widget.onChanged != null && value != null) {
          widget.onChanged!(value);
        }
      },
    );
  }
}
