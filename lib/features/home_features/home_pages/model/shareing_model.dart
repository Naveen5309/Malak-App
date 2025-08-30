import 'package:freezed_annotation/freezed_annotation.dart';
part 'shareing_model.freezed.dart';
part 'shareing_model.g.dart';

@freezed
abstract class ShareForm with _$ShareForm {
  const factory ShareForm({
    String? group_id,
    int? to_user_id,
    String? message,
    String? media_url,
    required int is_group_message,
    String? scheduled_at,
  }) = _ShareForm;

  factory ShareForm.empty() => const ShareForm(
    //    group_id: ,
    // to_user_id: ,
    message: '',
    media_url: '',
    is_group_message: 0,
    scheduled_at: '',
  );
  factory ShareForm.fromJson(Map<String, dynamic> json) => _$ShareFormFromJson(json);
}
