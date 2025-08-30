// class CountryModel {
//   final int id;
//   final String name;
//   final String iso2;
//   final String iso3;
//   final String phoneCode;

//   CountryModel({
//     required this.id,
//     required this.name,
//     required this.iso2,
//     required this.iso3,
//     required this.phoneCode,
//   });

//   factory CountryModel.fromJson(Map<String, dynamic> json) {
//     return CountryModel(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       iso2: json['iso2'] ?? '',
//       iso3: json['iso3'] ?? '',
//       phoneCode: json['phone_code'] ?? '',
//     );
//   }
// }

// class StateModel {
//   final int id;
//   final String name;
//   final String countryCode;
//   final int countryId;

//   StateModel({
//     required this.id,
//     required this.name,
//     required this.countryCode,
//     required this.countryId,
//   });

//   factory StateModel.fromJson(Map<String, dynamic> json) {
//     return StateModel(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       countryCode: json['country_code'] ?? '',
//       countryId: json['country_id'] ?? 0,
//     );
//   }
// }

// class CityModel {
//   final int id;
//   final String name;
//   final int stateId;
//   final String stateCode;
//   final int countryId;
//   final String countryCode;

//   CityModel({
//     required this.id,
//     required this.name,
//     required this.stateId,
//     required this.stateCode,
//     required this.countryId,
//     required this.countryCode,
//   });

//   factory CityModel.fromJson(Map<String, dynamic> json) {
//     return CityModel(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       stateId: json['state_id'] ?? 0,
//       stateCode: json['state_code'] ?? '',
//       countryId: json['country_id'] ?? 0,
//       countryCode: json['country_code'] ?? '',
//     );
//   }
// }
class CityState {
  final int id;
  final String name;
  final List<String> cities;

  CityState({required this.id, required this.name, required this.cities});

  factory CityState.fromJson(Map<String, dynamic> json) {
    return CityState(
      id: json['id'],
      name: json['name'],
      cities: List<String>.from(json['cities']),
    );
  }
}

class CountryModel {
  final int id;
  final String name;
  final String phoneCode;
  final List<CityState> states;

  CountryModel({
    required this.id,
    required this.name,
    required this.phoneCode,
    required this.states,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id'],
      name: json['name'],
      phoneCode: json['phone_code'],
      states: (json['states'] as List)
          .map((e) => CityState.fromJson(e))
          .toList(),
    );
  }
}
