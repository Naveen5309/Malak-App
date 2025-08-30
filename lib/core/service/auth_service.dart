import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/features/auth_features/model/sign_up_model.dart';
import 'package:malak/features/home_features/messages/model/block_users.dart';
import 'package:malak/features/home_features/home_pages/model/daily_affirmations.dart';
import 'package:malak/features/home_features/home_pages/model/get_comments.dart'
    hide User;
import 'package:malak/features/home_features/contacts/model/get_contacts.dart';
import 'package:malak/features/home_features/home_pages/model/get_feed.dart'
    hide Comment, User;
import 'package:malak/features/home_features/messages/model/get_group_chats.dart'
    hide Data;
import 'package:malak/features/home_features/messages/model/get_messages.dart'
    hide Data;
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:malak/features/home_features/profile/model/get_profile.dart'
    hide Data;
import 'package:malak/features/home_features/messages/model/get_groups.dart';
import 'package:malak/features/home_features/messages/model/get_single_chat_messages.dart'
    hide Data;
import 'package:malak/features/home_features/messages/model/get_user_model.dart';
import 'package:malak/features/home_features/messages/model/group_detail.dart'
    hide User;
import 'package:malak/features/home_features/home_pages/model/shareing_model.dart';
import 'package:malak/features/home_features/contacts/params/create_group_parm.dart';
import 'package:malak/core/service/dio.dart';
import 'package:malak/core/service/local_storage_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(
    ref.watch(dioProvider),
    ref.watch(localStorageServiceProvider),
  );
});

class AuthService {
  final Dio _dio;
  final LocalStorageService _localStorageService;
  AuthService(this._dio, this._localStorageService);

  Future<String> login(String countryCode, String phone) async {
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.sendOtpEndpoint,
        data: FormData.fromMap({'country_code': countryCode, 'phone': phone}),
      );
      return response.data['message'] ?? "Login successful.";
    });
  }

  Future<String?> signUp(SignupForm user) async {
    return await asyncGuard(() async {
      final rawMap = Map<String, dynamic>.from(user.toJson());
      final formDataMap = <String, dynamic>{};
      rawMap.forEach((key, value) {
        if (value != null &&
            key != 'profile_picture' &&
            key != 'isProfilePictureUpdated') {
          formDataMap[key] = value;
        }
      });
      if (user.profile_picture.isNotEmpty) {
        formDataMap['profile_picture'] = await MultipartFile.fromFile(
          user.profile_picture,
          filename: user.profile_picture.split('/').last,
        );
      }
      final response = await _dio.post(
        AppUrls.registerEndpoint,
        data: FormData.fromMap(formDataMap),
      );
      return response.data['message'] ?? "Register successful.";
    });
  }

  Future<String?> updateProfile(SignupForm user) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    return await asyncGuard(() async {
      final rawMap = Map<String, dynamic>.from(user.toJson());
      final formDataMap = <String, dynamic>{};
      rawMap.forEach((key, value) {
        if (value != null &&
            key != 'profile_picture' &&
            key != 'isProfilePictureUpdated') {
          formDataMap[key] = value;
        }
      });
      if (user.profile_picture.isNotEmpty) {
        formDataMap['profile_picture'] = await MultipartFile.fromFile(
          user.profile_picture,
          filename: user.profile_picture.split('/').last,
        );
      }

      final response = await _dio.post(
        AppUrls.updateProfileEndpoint,
        data: FormData.fromMap(formDataMap),
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );

      return response.data['message'] ?? "Profile updated successfully.";
    });
  }

  Future<String> forEmailCheck(String email) async {
    print('Calling forEmailCheck in AuthService');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.isemailexistsEndpoint,
        data: FormData.fromMap({'email': email}),
      );
      return response.data['message'] ?? "Email verified";
    });
  }

  Future<String> forFcmToken(fcmToken) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.updatefcmtokenEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({'fcm_token': fcmToken}),
      );
      return response.data['message'] ?? "fcm_token ";
    });
  }

  Future<String> forPhoneCheck(String countryCode, String phone) async {
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.isphoneexistsEndpoint,
        data: FormData.fromMap({'country_code': countryCode, 'phone': phone}),
      );
      return response.data['message'] ?? "phone verified";
    });
  }

  Future<String> verifyOtp(
    String countryCode,
    String phone,
    dynamic otp,
  ) async {
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.verifyotpEndpoint,
        data: FormData.fromMap({
          'phone': phone,
          'country_code': countryCode,
          'otp': otp,
        }),
      );
      await saveTokens(response.data['token']);
      print(response.data['token']);
      return response.data['message'] ?? "otp verified";
    });
  }

  Future<GetProfile> getProfile() async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.get(
        AppUrls.userProfileEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic profileJson = response.data;
      final profile = GetProfile.fromJson(profileJson);
      if (profile.data != null) {
        await _localStorageService.saveUserDetails(profile.data!);
      }

      return profile;
    });
  }

  Future<String> updateNotification(int status) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.updatenotifcationstatusEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({'is_notifications_enabled': status}),
      );

      return response.data['message'] ??
          "Notification status updated successfully.";
    });
  }

  Future<String> logout() async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.logoutEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );

      return response.data['message'] ??
          "Notification status updated successfully.";
    });
  }

  Future<String> updateContactsImportStatus(int status) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.updateImportContacts,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({'contact_import_enabled': status}),
      );

      return response.data['message'] ?? "Contact status updated successfully.";
    });
  }

  Future<List<Datum>> updateImportContacts(
    List<Map<String, dynamic>> contacts,
  ) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    final payload = {"contacts": contacts};

    final newContacts = await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.importContacts,
        data: payload,
        options: Options(
          headers: {'x-access-token': token, 'Accept': 'application/json'},
        ),
      );

      print('📥 Response Data: ${contacts.length} contacts processed');

      final dataList = response.data['data'] as List;
      return dataList.map((json) => Datum.fromJson(json)).toList();
    });
    final existingContacts = await _localStorageService.getSavedContacts();
    final allContacts = [...existingContacts, ...newContacts];
    await _localStorageService.saveContacts(allContacts);

    print(
      '💾 Added ${newContacts.length} contacts. Total in storage: ${allContacts.length}',
    );
    return newContacts;
  }

  // Future<List<Datum>> updateImportContacts(
  //   List<Map<String, dynamic>> contacts,
  // ) async {
  //   final token = await getTokens();
  //   if (token == null || token.isEmpty) {
  //     throw Exception("Authorization failed: Token is missing.");
  //   }
  //   final payload = {"contacts": contacts};

  //   final newContacts = await asyncGuard(() async {
  //     final response = await _dio.post(
  //       AppUrls.importContacts,
  //       data: payload,
  //       options: Options(
  //         headers: {'x-access-token': token, 'Accept': 'application/json'},
  //       ),
  //     );

  //     print('📥 Response Data: ${contacts.length} contacts processed');

  //     final dataList = response.data['data'] as List;
  //     return dataList.map((json) => Datum.fromJson(json)).toList();
  //   });
  //   final existingContacts = await _localStorageService.getSavedContacts();
  //   final allContacts = [...existingContacts, ...newContacts];
  //   await _localStorageService.saveContacts(allContacts);

  //   print(
  //     '💾 Added ${newContacts.length} contacts. Total in storage: ${allContacts.length}',
  //   );
  //   return newContacts;
  // }
  // Future<List<Datum>> updateImportContacts(List<Map<String, dynamic>> contacts) async {
  //   final token = await getTokens();
  //   if (token == null || token.isEmpty) {
  //     throw Exception("Authorization failed: Token is missing.");
  //   }

  //   // 🔹 Step 1: Create map of phone -> local name
  //   final localNameByPhone = {
  //     for (final contact in contacts) contact['phone'] as String: contact['name'] as String,
  //   };

  //   final payload = {"contacts": contacts};

  //   // 🔹 Step 2: Call backend and match contacts
  //   final newContacts = await asyncGuard(() async {
  //     final response = await _dio.post(
  //       AppUrls.importContacts,
  //       data: payload,
  //       options: Options(headers: {'x-access-token': token, 'Accept': 'application/json'}),
  //     );

  //     print('📥 Response Data: ${contacts.length} contacts processed');

  //     final dataList = response.data['data'] as List;

  //     // 🔹 Step 3: Override backend name with local name by phone match
  //     return dataList.map((json) {
  //       final datum = Datum.fromJson(json);
  //       final localName = localNameByPhone[datum.phone ?? ''];

  //       return Datum(
  //         id: datum.id,
  //         userId: datum.userId,
  //         name: localName ?? datum.name, // ✅ Use local name if exists
  //         phone: datum.phone,
  //         email: datum.email,
  //         countryCode: datum.countryCode,
  //         profilePicture: datum.profilePicture,
  //         createdAt: datum.createdAt,
  //         updatedAt: datum.updatedAt,
  //         needInvite: datum.needInvite,
  //       );
  //     }).toList();
  //   });

  //   // 🔹 Step 4: Optionally merge with existing (or replace if you prefer)
  //   final existingContacts = _localStorageService.getSavedContacts();
  //   final mergedMap = {
  //     for (final c in [...existingContacts, ...newContacts]) c.phone ?? '': c,
  //   };
  //   final allContacts = mergedMap.values.toList();

  //   // 🔹 Step 5: Save to local storage
  //   await _localStorageService.saveContacts(allContacts);

  //   print('💾 Saved ${newContacts.length} new contacts. Total in local: ${allContacts.length}');
  //   return newContacts;
  // }

  // Future<GetContacts> getContacts() async {
  //   final token = await getTokens();
  //   if (token == null || token.isEmpty) {
  //     throw Exception("Authorization failed: Token is missing.");
  //   }
  //   print('Token used for Authorization: $token');

  //   return await asyncGuard(() async {
  //     final response = await _dio.post(
  //       AppUrls.getcontactsEndpoint,
  //       options: Options(headers: {'x-access-token': '$token', 'Accept': 'application/json'}),
  //     );
  //     final dynamic ordersJson = response.data;
  //     return GetContacts.fromJson(ordersJson);
  //   });
  // }

  Future<String?> createGroup(CreateGroup group) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }

    return await asyncGuard(() async {
      final rawMap = Map<String, dynamic>.from(group.toJson());
      final formData = FormData();
      rawMap.forEach((key, value) {
        if (value != null &&
            key != 'profile_picture' &&
            key != 'isProfilePictureUpdated' &&
            key != 'user_ids') {
          formData.fields.add(MapEntry(key, value.toString()));
        }
      });
      if (group.user_ids.isNotEmpty) {
        for (var userId in group.user_ids) {
          formData.fields.add(MapEntry('user_ids[]', userId.toString()));
        }
      }
      if (group.profile_picture.isNotEmpty) {
        formData.files.add(
          MapEntry(
            'profile_picture',
            await MultipartFile.fromFile(
              group.profile_picture,
              filename: group.profile_picture.split('/').last,
            ),
          ),
        );
      }

      final response = await _dio.post(
        AppUrls.creategroupEndpoint,
        data: formData,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );

      print('FormData fields: ${formData.fields}');
      return jsonEncode(response.data);
    });
  }

  Future<String> feedShare({String? text, String? audioFilePath}) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }

    return await asyncGuard(() async {
      final formDataMap = <String, dynamic>{};

      if (text != null && text.isNotEmpty) {
        formDataMap['text'] = text;
      }

      if (audioFilePath != null && audioFilePath.isNotEmpty) {
        formDataMap['file'] = await MultipartFile.fromFile(
          audioFilePath,
          filename: audioFilePath.split('/').last,
        );
      }

      final response = await _dio.post(
        AppUrls.createfeedEndpoint,
        data: FormData.fromMap(formDataMap),
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );

      return response.data['message'] ?? "Request shared successfully.";
    });
  }

  Future<String> share({required ShareForm form}) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }

    return await asyncGuard(() async {
      final formDataMap = <String, dynamic>{};
      if (form.group_id != null && form.group_id!.isNotEmpty) {
        formDataMap['group_id'] = form.group_id;
      }
      formDataMap['scheduled_at'] = form.scheduled_at;
      formDataMap['message'] = form.message;
      formDataMap['is_group_message'] = form.is_group_message;
      formDataMap['to_user_id'] = form.to_user_id;
      print("Processing audio file: ${form.media_url}");

      if (form.media_url != null && form.media_url!.isNotEmpty) {
        formDataMap['media_url'] = await MultipartFile.fromFile(
          form.media_url!,
          filename: form.media_url!.split('/').last,
        );
      }
      final response = await _dio.post(
        AppUrls.sendmessageEndpoint,
        data: FormData.fromMap(formDataMap),
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );

      return response.data['message'] ?? "Request shared successfully.";
    });
  }

  Future<PaginationResponse<Feed>> getFeed({int? page = 1}) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.get(
        '/get-feeds?page=$page',
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      final feed = GetFeed.fromJson(ordersJson);
      return PaginationResponse<Feed>(
        currentPage: feed.data?.currentPage ?? 0,
        totalPages: feed.data?.lastPage ?? 0,
        data: feed.data?.data ?? [],
      );
    });
  }

  Future<List<DailyAffirmation>> getDailyAffirmation({int? page}) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }

    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.get(
        AppUrls.getdailyaffirmationsEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );

      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final decoded = DailyAffirmations.fromJson(response.data);
      return decoded.data ?? [];
    });
  }

  // Future<DailyAffirmation> getDailyAffirmation({int? page}) async {
  //   final token = await getTokens();
  //   if (token == null || token.isEmpty) {
  //     throw Exception("Authorization failed: Token is missing.");
  //   }
  //   print('Token used for Authorization: $token');

  //   return await asyncGuard(() async {
  //     final response = await _dio.get(
  //       AppUrls.getdailyaffirmationsEndpoint,
  //       options: Options(headers: {'x-access-token': '$token', 'Accept': 'application/json'}),
  //     );
  //     print('Response Headers: ${response.headers}');
  //     print('Response Data: ${response.data}');

  //     final dynamic ordersJson = response.data;
  //     return DailyAffirmation.fromJson(ordersJson);
  //   });
  // }

  Future<String> like(int feedId, int status) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.togglelikeEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({'feed_id': feedId, 'status': status}),
      );

      return response.data['message'] ?? "Like";
    });
  }

  Future<String> comment(int feedId, String comment) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.addcommentEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({'feed_id': feedId, 'comment': comment}),
      );

      return response.data['message'] ?? "Like";
    });
  }

  Future<GetComments> postComments(int feedId, {int? page = 1}) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.post(
        "/get-feed-comments?page=$page",
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({'feed_id': feedId}),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      return GetComments.fromJson(ordersJson);
    });
  }

  Future<PaginationResponse<GetComments>> postComment(
    int feedId, {
    int? page = 1,
  }) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.post(
        "/get-feed-comments?page=$page",
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({'feed_id': feedId}),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      final comments = GetComments.fromJson(ordersJson);
      return PaginationResponse<GetComments>(
        currentPage: comments.pagination?.currentPage ?? 0,
        totalPages: comments.pagination?.lastPage ?? 0,
        data: [comments],
      );
    });
  }

  Future<GetGroups> getGroups() async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.get(
        AppUrls.getgroupslistEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      return GetGroups.fromJson(ordersJson);
    });
  }

  Future<GroupDetail> groupDetails(String groupId) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.get(
        '/get-group-detail/$groupId',
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      return GroupDetail.fromJson(ordersJson);
    });
  }

  Future<PaginationResponse<Messages>> getGroupMessages(
    int? groupId,
    int isGroupMessage, {
    int? pages = 1,
  }) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }

    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.post(
        "/get-messages?page=$pages",
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({
          'group_id': groupId,
          "is_group_message": isGroupMessage,
        }),
      );

      final dynamic responseData = response.data;
      final GetMessages chat = GetMessages.fromJson(responseData);

      return PaginationResponse<Messages>(
        currentPage: chat.data?.currentPage ?? 1,
        totalPages: chat.data?.lastPage ?? 1,
        data: chat.data?.data ?? [],
      );
    });
  }

  Future<GetMessages> getMessages(String? groupId, int isGroupMessage) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.getmessagesEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({
          'group_id': groupId,
          "is_group_message": isGroupMessage,
        }),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      return GetMessages.fromJson(ordersJson);
    });
  }

  Future<GetUserMessages> getUserMessages(
    int? userId,
    int isGroupMessage,
  ) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.getmessagesEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({
          'user_id': userId,
          "is_group_message": isGroupMessage,
        }),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      return GetUserMessages.fromJson(ordersJson);
    });
  }

  Future<PaginationResponse<User>> SingleChats(
    int? userId,
    int isGroupMessage, {
    int? pages = 1,
  }) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }

    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.post(
        "/get-messages?page=$pages",
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({
          'user_id': userId,
          "is_group_message": isGroupMessage,
        }),
      );

      final dynamic responseData = response.data;
      final GetUserMessages chat = GetUserMessages.fromJson(responseData);

      return PaginationResponse<User>(
        currentPage: chat.data?.currentPage ?? 1,
        totalPages: chat.data?.lastPage ?? 1,
        data: chat.data?.data ?? [],
      );
    });
  }

  Future<PaginationResponse<Info>> getAllSingleChats({int? page = 1}) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.get(
        '/message/personal-list?page=$page',
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      final feed = GetSingleChatMessages.fromJson(ordersJson);
      return PaginationResponse<Info>(
        currentPage: feed.data?.currentPage ?? 0,
        totalPages: feed.data?.lastPage ?? 0,
        data: feed.data?.data ?? [],
      );
    });
  }

  Future<GetSingleChatMessages> getSingleChatMessages() async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.get(
        AppUrls.messagepersonallistEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      return GetSingleChatMessages.fromJson(ordersJson);
    });
  }

  Future<PaginationResponse<Groups>> getAllGroups({int? page = 1}) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.get(
        '/message/group-list?page=$page',
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      final feed = GetGroupChatMessages.fromJson(ordersJson);
      return PaginationResponse<Groups>(
        currentPage: feed.data?.currentPage ?? 0,
        totalPages: feed.data?.lastPage ?? 0,
        data: feed.data?.data ?? [],
      );
    });
  }

  Future<GetGroupChatMessages> getGroupChatMessages() async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.get(
        AppUrls.messagegrouplistEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      return GetGroupChatMessages.fromJson(ordersJson);
    });
  }

  Future<String> markAsRead(int userId, int isGroupMessage) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.markconversationreadEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({
          'user_id': userId,
          'is_group_message': isGroupMessage,
        }),
      );

      return response.data['message'] ?? "Like";
    });
  }

  Future<String> markAsGroupRead(int groupId, int isGroupMessage) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.markconversationreadEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({
          'group_id': groupId,
          'is_group_message': isGroupMessage,
        }),
      );

      return response.data['message'] ?? "Like";
    });
  }

  Future<String> blockUser(int userId) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.blockuserEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({'blocked_user_id': userId}),
      );

      return response.data['message'] ?? "blocked";
    });
  }

  Future<String> unBlockUser(int userId) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.unblockuserEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({'blocked_user_id': userId}),
      );

      return response.data['message'] ?? "blocked";
    });
  }

  Future<BlockedUsers> getBlockUsers() async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');

    return await asyncGuard(() async {
      final response = await _dio.get(
        AppUrls.blockedusersEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
      );
      // print('Response Headers: ${response.headers}');
      // print('Response Data: ${response.data}');
      final dynamic ordersJson = response.data;
      return BlockedUsers.fromJson(ordersJson);
    });
  }

  Future<String> messageReactions(int message_id, String reaction) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.messageReactions,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({
          "reaction": reaction,
          "message_id": message_id,
        }),
      );

      return response.data['message'] ?? "reactions";
    });
  }

  Future<String> removeMessageReactions(int message_id) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.removemessageReaction,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({"message_id": message_id}),
      );

      return response.data['message'] ?? "reactions";
    });
  }

  Future<String> changePassword(String oldPassword, String newPassword) async {
    final token = await getTokens();
    if (token == null || token.isEmpty) {
      throw Exception("Authorization failed: Token is missing.");
    }
    print('Token used for Authorization: $token');
    return await asyncGuard(() async {
      final response = await _dio.post(
        AppUrls.blockuserEndpoint,
        options: Options(
          headers: {'x-access-token': '$token', 'Accept': 'application/json'},
        ),
        data: FormData.fromMap({
          "old_password": oldPassword,
          "new_password": newPassword,
        }),
      );

      return response.data['message'] ?? "password changed";
    });
  }

  Future<void> saveTokens(String tokens) async {
    await _localStorageService.setToken(tokens);
  }

  Future<String?> getTokens() async {
    return await _localStorageService.getToken();
  }
}

Future<T> asyncGuard<T>(
  Future<T> Function() future, {
  Future<T> Function()? dioError,
}) async {
  try {
    return await future();
  } on DioException catch (e) {
    if (dioError != null) {
      if (e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.unknown) {
        return await dioError();
      }
    }
    throw e.message ?? e.error.toString();
  } on FormatException catch (_) {
    throw "Unable to process data from server";
  } catch (e) {
    rethrow;
  }
}
