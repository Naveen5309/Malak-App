import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/auth_features/model/sign_up_model.dart';
import 'package:malak/features/home_features/profile/model/get_profile.dart';

class SignupFormNotifier extends Notifier<SignupForm> {
  @override
  SignupForm build() => SignupForm.empty();

  List<String> filteredCities = [];
  final Map<String, List<String>> usCitiesByState = {
    'California': ['Los Angeles', 'San Diego', 'San Jose', 'San Francisco'],
    'Texas': ['Houston', 'Dallas', 'Austin', 'San Antonio'],
    'New York': ['New York', 'Buffalo', 'Rochester'],
    'Florida': ['Miami', 'Orlando', 'Tampa'],
    'Illinois': ['Chicago', 'Aurora'],
  };
  void updatesState(String value) {
    state = state.copyWith(state: value);
  }

  void updatesCity(String value) {
    state = state.copyWith(city: value);
  }

  void filterCitiesByState(String state) {
    filteredCities = usCitiesByState[state] ?? [];
    this.state = this.state.copyWith(city: ''); 
  }

  void updateName(String name) => state = state.copyWith(name: name);
  void updatefcm(String fcm) => state = state.copyWith(fcm_token: fcm);
  void updateZipCode(String zipCode) => state = state.copyWith(zip_code: zipCode);
  void updateLatitude(String latitude) => state = state.copyWith(latitude: latitude);
  void updateLongitude(String longitude) => state = state.copyWith(longitude: longitude);
  void updateEmail(String email) => state = state.copyWith(email: email);
  void updatePhone(String phone) => state = state.copyWith(phone: phone);
  void updateCountry(String country) => state = state.copyWith(country_code: country);
  void updateState(String stateName) => state = state.copyWith(state: stateName);
  void updateCity(String city) => state = state.copyWith(city: city);
  void updateAddress(String address) => state = state.copyWith(address: address);
  void updateProfilePicture(String profilePicture) =>
      state = state.copyWith(profile_picture: profilePicture);

  void updateFormData(GetProfile profile) {
    state = SignupForm(
      name: profile.data?.name ?? '',
      email: profile.data?.email ?? '',
      country_code: profile.data?.countryCode?.toString() ?? '',
      phone: profile.data?.phone ?? '',
      address: profile.data?.address ?? '',
      city: profile.data?.city ?? '',
      state: profile.data?.state ?? '',
      zip_code: profile.data?.zipCode ?? '',
      latitude: profile.data?.latitude ?? '',
      longitude: profile.data?.longitude ?? '',
      fcm_token: profile.data?.fcmToken ?? '',
      // profile_picture: profile.data?.profilePicture ?? '',
    );
  }

  void resetForm() => state = SignupForm.empty();

  
}
