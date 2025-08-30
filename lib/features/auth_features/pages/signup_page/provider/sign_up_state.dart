import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/auth_features/pages/signup_page/provider/sign_up_provider.dart';

final selectedStateProvider = StateProvider<String?>((ref) => null);
final selectedCityProvider = StateProvider<String?>((ref) => null);

final cityListProvider = Provider<List<String>>((ref) {
  final state = ref.watch(selectedStateProvider);
  final notifier = ref.read(signupFormProvider.notifier);

  if (state != null && notifier.usCitiesByState.containsKey(state)) {
    return notifier.usCitiesByState[state]!;
  }
  return [
    'New York',
    'Los Angeles',
    'Chicago',
    'Houston',
    'Phoenix',
    'Philadelphia',
    'San Antonio',
    'San Diego',
    'Dallas',
    'San Jose',
    'Austin',
    'Jacksonville',
    'Fort Worth',
    'Columbus',
    'Charlotte',
    'San Francisco',
    'Indianapolis',
    'Seattle',
    'Denver',
    'Washington',
  ];
});
