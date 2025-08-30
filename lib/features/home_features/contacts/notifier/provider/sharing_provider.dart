import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/home_pages/model/shareing_model.dart';
import 'package:malak/features/home_features/home_pages/notifier/shareing_notifier.dart';

final shareFormProvider = NotifierProvider<ShareingNotifier, ShareForm>(() {
  return ShareingNotifier();
});
