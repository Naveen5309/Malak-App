// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_import_contacts.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$updateImportedContactsStatusHash() =>
    r'062337582a49d7e0440993e9e5c42bd787fdf133';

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

/// See also [updateImportedContactsStatus].
@ProviderFor(updateImportedContactsStatus)
const updateImportedContactsStatusProvider =
    UpdateImportedContactsStatusFamily();

/// See also [updateImportedContactsStatus].
class UpdateImportedContactsStatusFamily extends Family<AsyncValue<String>> {
  /// See also [updateImportedContactsStatus].
  const UpdateImportedContactsStatusFamily();

  /// See also [updateImportedContactsStatus].
  UpdateImportedContactsStatusProvider call(int status) {
    return UpdateImportedContactsStatusProvider(status);
  }

  @override
  UpdateImportedContactsStatusProvider getProviderOverride(
    covariant UpdateImportedContactsStatusProvider provider,
  ) {
    return call(provider.status);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'updateImportedContactsStatusProvider';
}

/// See also [updateImportedContactsStatus].
class UpdateImportedContactsStatusProvider
    extends AutoDisposeFutureProvider<String> {
  /// See also [updateImportedContactsStatus].
  UpdateImportedContactsStatusProvider(int status)
    : this._internal(
        (ref) => updateImportedContactsStatus(
          ref as UpdateImportedContactsStatusRef,
          status,
        ),
        from: updateImportedContactsStatusProvider,
        name: r'updateImportedContactsStatusProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$updateImportedContactsStatusHash,
        dependencies: UpdateImportedContactsStatusFamily._dependencies,
        allTransitiveDependencies:
            UpdateImportedContactsStatusFamily._allTransitiveDependencies,
        status: status,
      );

  UpdateImportedContactsStatusProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.status,
  }) : super.internal();

  final int status;

  @override
  Override overrideWith(
    FutureOr<String> Function(UpdateImportedContactsStatusRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateImportedContactsStatusProvider._internal(
        (ref) => create(ref as UpdateImportedContactsStatusRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        status: status,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<String> createElement() {
    return _UpdateImportedContactsStatusProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateImportedContactsStatusProvider &&
        other.status == status;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, status.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateImportedContactsStatusRef on AutoDisposeFutureProviderRef<String> {
  /// The parameter `status` of this provider.
  int get status;
}

class _UpdateImportedContactsStatusProviderElement
    extends AutoDisposeFutureProviderElement<String>
    with UpdateImportedContactsStatusRef {
  _UpdateImportedContactsStatusProviderElement(super.provider);

  @override
  int get status => (origin as UpdateImportedContactsStatusProvider).status;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
