import 'package:malak/features/home_features/contacts/model/get_contacts.dart';

class GetImportedContactsResponse {
  final String status;
  final String message;
  final List<Datum> data;

  GetImportedContactsResponse({required this.status, required this.message, required this.data});

  factory GetImportedContactsResponse.fromJson(Map<String, dynamic> json) {
    return GetImportedContactsResponse(
      status: json['status'],
      message: json['message'],
      data: (json['data'] as List).map((e) => Datum.fromJson(e)).toList(),
    );
  }
}
