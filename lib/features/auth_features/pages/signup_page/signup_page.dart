import 'dart:async';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/custom_text_feild.dart';
import 'package:malak/core/utils/image_picker.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/validator.dart';
import 'package:malak/features/auth_features/auth_notifier.dart';
import 'package:malak/features/auth_features/pages/signup_page/notifier/sign_up_notifier.dart';
import 'package:malak/features/auth_features/pages/signup_page/provider/sign_up_provider.dart';
import 'package:malak/features/auth_features/pages/signup_page/provider/sign_up_state.dart';
import 'package:malak/features/auth_features/provider/email_notifier.dart';
import 'package:malak/features/auth_features/provider/phone_notifier.dart';

class SignupPage extends ConsumerStatefulWidget {
  SignupPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  Country? selectCountry;
  Country _selectedCountry = Country.parse("US");
  final _formsKey = GlobalKey<FormState>();
  Timer? _debounce;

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
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(signupFormProvider.notifier).updateCountry(_selectedCountry.phoneCode);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final emailState = ref.watch(emailNotifierProvider);
    final phoneState = ref.watch(phoneNotifierProvider);
    final notifier = ref.read(signupFormProvider.notifier);

    final validate = ref.watch(validatorsProvider);
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.only(left: 24),
          child: Form(
            key: _formsKey,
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
                            'Create an Account',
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
                        hintText: 'Full name',
                        validator: (val) => validate.validateName(val),
                        onChanged: notifier.updateName,
                      ),
                      12.verticalSpace,
                      CustomTextField(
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
                      CustomTextField(
                        hintText: 'Phone number',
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
                        onChanged: (value) {
                          notifier.updatePhone(value);
                          if (_debounce?.isActive ?? false) _debounce!.cancel();
                          _debounce = Timer(Duration(seconds: 2), () async {
                            ref
                                .read(phoneNotifierProvider.notifier)
                                .isPhoneCheck((selectCountry ?? _selectedCountry).phoneCode, value);
                          });
                        },
                        validator: validate.validatePhone,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        prefix: _buildPhonePrefixWidget(notifier),
                      ),
                      12.verticalSpace,
                      Row(
                        children: [
                          SizedBox(
                            height: 80.h,
                            width: 158.w,
                            child: CustomDropDown(
                              cities: usStates,
                              onChanged: (value) {
                                notifier.updateState(value);
                                ref.read(selectedStateProvider.notifier).state = value;
                                ref.read(signupFormProvider.notifier).filterCitiesByState(value);
                                ref.read(selectedCityProvider.notifier).state = null;
                              },
                              title: "State",
                            ),
                          ),
                          15.horizontalSpace,
                          SizedBox(
                            height: 80.h,
                            width: 158.w,
                            child: CustomDropDown(
                              title: 'City',
                              cities:
                                  notifier.filteredCities.isNotEmpty
                                      ? notifier.filteredCities
                                      : defaultUSCities,
                              onChanged: (value) {
                                notifier.updateCity(value);
                                ref.read(selectedCityProvider.notifier).state = value;
                              },
                            ),
                          ),
                        ],
                      ),
                      CustomTextField(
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
                    title: 'Submit',
                    onClick: () {
                      if (_formsKey.currentState!.validate()) {
                        _formsKey.currentState?.save();

                        ref.read(authNotifierProvider.notifier).signUp();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please fill  required feilds'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                ),

                45.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhonePrefixWidget(SignupFormNotifier notifier) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Container(
        padding: EdgeInsets.all(5),
        height: 48,
        width: 108.w,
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
                  exclude: <String>[],
                  favorite: <String>['US'],
                  showPhoneCode: true,
                  onSelect: (Country country) {
                    notifier.updateCountry(country.phoneCode);
                    setState(() {
                      if (selectCountry == null) {
                        _selectedCountry = country;
                      }
                      selectCountry = country;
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
                        borderSide: BorderSide(color: Color(0xFF8C98A8).withValues(alpha: 0.2)),
                      ),
                    ),
                  ),
                );
              },
              icon: Text(
                selectCountry != null
                    ? '${selectCountry!.flagEmoji} +${selectCountry!.phoneCode}'
                    : '${_selectedCountry.flagEmoji} +${_selectedCountry.phoneCode}',
                style: TextStyle(fontSize: 16.sp, color: MalakColors.textPrimary),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 11, top: 5),
              child: Image.asset('assets/images/ic_vector.png', width: 10, height: 12),
            ),
          ],
        ),
      ),
    );
  }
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
