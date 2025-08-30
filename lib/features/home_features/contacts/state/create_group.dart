import 'package:freezed_annotation/freezed_annotation.dart';
part 'create_group.freezed.dart';

@freezed
abstract class CreateGroupState with _$CreateGroupState {
  const factory CreateGroupState({
    required CreateGroupStateEvent groupEvent,
    String? response,
    String? body,
  }) = _CreateGroupState;
}

enum CreateGroupStateEvent { createGroup, logout }
