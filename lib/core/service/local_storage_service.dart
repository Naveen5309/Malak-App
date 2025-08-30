import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/contacts/model/get_contacts.dart';
import 'package:malak/features/home_features/profile/model/get_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_storage_service.g.dart';

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  return throw UnimplementedError();
}

@Riverpod(keepAlive: false)
LocalStorageService localStorageService(Ref ref) {
  return LocalStorageService(ref.watch(sharedPreferencesProvider));
}

class LocalStorageService {
  final SharedPreferences _preferences;

  LocalStorageService(this._preferences);

  static const String _authTokenKey = "token";
  static const String _userContactsKey = "user_contacts";
  static const String _userLoginSaved = "user";
  static const String _userDetailsKey = "user_details";
    static const String _fcmTokenKey = "fcm_token";
  Future<void> setToken(String token) async {
    await _preferences.setString(_authTokenKey, token);
  }
  Future<void> setFcmToken(String fcmToken) async {
    await _preferences.setString(_fcmTokenKey, fcmToken);
  }

  String? getFcmToken() {
    return _preferences.getString(_fcmTokenKey);
  }
  Future<void> setUserLoginSaved(bool isLoginSaved) async {
    await _preferences.setBool(_userLoginSaved, isLoginSaved);
  }

  bool getUserLoginSaved() {
    return _preferences.getBool(_userLoginSaved) ?? false;
  }

  String? getToken() {
    return _preferences.getString(_authTokenKey);
  }

  Future<void> saveContacts(List<Datum> contacts) async {
    final String jsonString = jsonEncode(contacts.map((c) => c.toJson()).toList());
    await _preferences.setString(_userContactsKey, jsonString);
  }
  // Future<void> saveContacts(List<Datum> contacts) async {
  //     try {
  //       final String jsonString = await compute(_encodeContacts, contacts); // ✅
  //       await _preferences.setString(_userContactsKey, jsonString); // ✅
  //     } catch (e) {
  //       print("Saving contacts failed: $e"); // ✅
  //     }
  //   }

  //   // ✅ ADDED: Background isolate encoding
  //   static String _encodeContacts(List<Datum> contacts) {
  //     return jsonEncode(contacts.map((c) => c.toJson()).toList()); // ✅
  //   }
  // Retrieve Contacts
  List<Datum> getSavedContacts() {
    final jsonString = _preferences.getString(_userContactsKey);
    if (jsonString == null) return [];

    try {
      final List<dynamic> decodedList = jsonDecode(jsonString);
      final data = decodedList.map((item) => Datum.fromJson(item)).toList();
      data.sort((a, b) {
        final hasUserIdA = a.userId != null;
        final hasUserIdB = b.userId != null;

        if (hasUserIdA && !hasUserIdB) return -1;
        if (!hasUserIdA && hasUserIdB) return 1;

        final nameA = a.name?.trim() ?? '';
        final nameB = b.name?.trim() ?? '';

        final isNameAValid = RegExp(r'^[a-zA-Z]').hasMatch(nameA);
        final isNameBValid = RegExp(r'^[a-zA-Z]').hasMatch(nameB);

        if (isNameAValid && !isNameBValid) return -1;
        if (!isNameAValid && isNameBValid) return 1;

        return nameA.toLowerCase().compareTo(nameB.toLowerCase());
      });

      // final filteredContacts =
      //     data..sort((a, b) {
      //       final nameA = a.name?.trim() ?? '';
      //       final nameB = b.name?.trim() ?? '';

      //       final isNameAValid = RegExp(r'^[a-zA-Z]').hasMatch(nameA);
      //       final isNameBValid = RegExp(r'^[a-zA-Z]').hasMatch(nameB);

      //       if (isNameAValid && !isNameBValid) return -1;
      //       if (!isNameAValid && isNameBValid) return 1;

      //       return nameA.toLowerCase().compareTo(nameB.toLowerCase());
      //     });

      // final result = filteredContacts;
      // return result;
      return data;
    } catch (e) {
      return [];
    }
  }

  Future<void> saveUserDetails(Data user) async {
    final String jsonString = jsonEncode(user.toJson());
    await _preferences.setString(_userDetailsKey, jsonString);
  }

  // ✅ UPDATED: Get user details
  Data? getUserDetails() {
    final jsonString = _preferences.getString(_userDetailsKey);
    if (jsonString == null) return null;

    try {
      final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
      return Data.fromJson(jsonMap);
    } catch (e) {
      return null;
    }
  }

  Future<void> clearSesion() async {
    _preferences.remove(_authTokenKey);
    // _preferences.remove(_userContactsKey);
    _preferences.remove(_userLoginSaved);
    _preferences.remove(_userDetailsKey);
    print("🔥 After clearing - token: ${_preferences.getString(_authTokenKey)}");
    print("🔥 After clearing - user details: ${_preferences.getString(_userDetailsKey)}");
  }
}
