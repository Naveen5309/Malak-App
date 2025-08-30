import 'package:flutter_riverpod/flutter_riverpod.dart';

final validatorsProvider = Provider<Validators>((ref) => Validators());

class Validators {
  String? validateEmail(String email) {
    if (email.isEmpty) {
      return 'Please enter email';
    }
    if (!RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Please enter password';
    }
    if (password.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  String? validateConfirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }
    if (password != confirmPassword) {
      return 'Passwords do not match';
    }
    return null;
  }

  String? validateName(String? name) {
    if (name == null || name.trim().isEmpty) return 'Name is required';
    return null;
  }

  String? validatePhone(String? phone) {
    if (phone == null || phone.trim().isEmpty) return 'Phone number is required';
    if (phone.length != 10) return 'Phone number must be exactly 10 digits';
    if (!RegExp(r'^[0-9]{10}$').hasMatch(phone)) return 'Invalid phone number';
    return null;
  }

  String? validateAddress(String? address) {
    if (address == null || address.trim().isEmpty) return 'Address is required';
    return null;
  }

  String? validateCategories(dynamic categories) {
    if (categories == null || (categories is List && categories.isEmpty)) {
      return 'Please select at least one category';
    }
    return null;
  }

  String? validateStates(String? states) {
    if (states == null || states.trim().isEmpty) return 'State is required';
    return null;
  }

  String? validateCities(dynamic city) {
    if (city == null || (city is List && city.isEmpty)) {
      return 'City is required';
    }
    return null;
  }

  String? validateOtp(String? otp) {
    if (otp == null || otp.trim().isEmpty) {
      return 'Please enter OTP';
    }

    return null;
  }
}
