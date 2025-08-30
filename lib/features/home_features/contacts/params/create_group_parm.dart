import 'package:freezed_annotation/freezed_annotation.dart';
part 'create_group_parm.freezed.dart';
part 'create_group_parm.g.dart';

@freezed
abstract class CreateGroup with _$CreateGroup {
  const factory CreateGroup({
    required String group_name,
    required List<int> user_ids,

    @Default('') String profile_picture,
    @Default('') String group_description,
    @Default('') String group_type,
  }) = _CreateGroup;

  factory CreateGroup.empty() =>
      const CreateGroup(group_name: '', profile_picture: '', user_ids: []);
  factory CreateGroup.fromJson(Map<String, dynamic> json) => _$CreateGroupFromJson(json);
}
