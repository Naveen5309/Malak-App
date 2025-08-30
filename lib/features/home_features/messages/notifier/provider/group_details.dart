import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/messages/model/group_detail.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'group_details.g.dart';

@riverpod
FutureOr<GroupDetail> groupDetails(Ref ref, String groupId) async {
  final feed = await ref.read(authServiceProvider).groupDetails(groupId);
  return feed;
}
