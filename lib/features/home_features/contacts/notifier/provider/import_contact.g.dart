// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_contact.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$updateImportedContactsHash() =>
    r'bd2e02fba30d41cb813abff518b20758b9626d96';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [updateImportedContacts].
@ProviderFor(updateImportedContacts)
const updateImportedContactsProvider = UpdateImportedContactsFamily();

/// See also [updateImportedContacts].
class UpdateImportedContactsFamily extends Family<AsyncValue<List<Datum>>> {
  /// See also [updateImportedContacts].
  const UpdateImportedContactsFamily();

  /// See also [updateImportedContacts].
  UpdateImportedContactsProvider call(List<Map<String, dynamic>> contacts) {
    return UpdateImportedContactsProvider(contacts);
  }

  @override
  UpdateImportedContactsProvider getProviderOverride(
    covariant UpdateImportedContactsProvider provider,
  ) {
    return call(provider.contacts);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'updateImportedContactsProvider';
}

/// See also [updateImportedContacts].
class UpdateImportedContactsProvider
    extends AutoDisposeFutureProvider<List<Datum>> {
  /// See also [updateImportedContacts].
  UpdateImportedContactsProvider(List<Map<String, dynamic>> contacts)
    : this._internal(
        (ref) =>
            updateImportedContacts(ref as UpdateImportedContactsRef, contacts),
        from: updateImportedContactsProvider,
        name: r'updateImportedContactsProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$updateImportedContactsHash,
        dependencies: UpdateImportedContactsFamily._dependencies,
        allTransitiveDependencies:
            UpdateImportedContactsFamily._allTransitiveDependencies,
        contacts: contacts,
      );

  UpdateImportedContactsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.contacts,
  }) : super.internal();

  final List<Map<String, dynamic>> contacts;

  @override
  Override overrideWith(
    FutureOr<List<Datum>> Function(UpdateImportedContactsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateImportedContactsProvider._internal(
        (ref) => create(ref as UpdateImportedContactsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        contacts: contacts,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Datum>> createElement() {
    return _UpdateImportedContactsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateImportedContactsProvider &&
        other.contacts == contacts;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, contacts.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateImportedContactsRef on AutoDisposeFutureProviderRef<List<Datum>> {
  /// The parameter `contacts` of this provider.
  List<Map<String, dynamic>> get contacts;
}

class _UpdateImportedContactsProviderElement
    extends AutoDisposeFutureProviderElement<List<Datum>>
    with UpdateImportedContactsRef {
  _UpdateImportedContactsProviderElement(super.provider);

  @override
  List<Map<String, dynamic>> get contacts =>
      (origin as UpdateImportedContactsProvider).contacts;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
