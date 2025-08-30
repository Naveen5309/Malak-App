import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/home_pages/model/daily_affirmations.dart';
import 'package:malak/core/service/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'daily_affiremations.g.dart';

@riverpod
FutureOr<List<DailyAffirmation>> getrDailyAffermations(Ref ref) async {
  final feed = await ref.read(authServiceProvider).getDailyAffirmation();
  return feed;
}
