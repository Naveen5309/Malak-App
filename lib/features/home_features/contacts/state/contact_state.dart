import 'package:freezed_annotation/freezed_annotation.dart';
 part 'contact_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({String? response, String? body}) = _HomeState;
}
