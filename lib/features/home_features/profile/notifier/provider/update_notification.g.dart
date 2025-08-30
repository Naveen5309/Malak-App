// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_notification.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$updateNotificationHash() =>
    r'e4454b6c021633986898961df75678953da63eb5';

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

/// See also [updateNotification].
@ProviderFor(updateNotification)
const updateNotificationProvider = UpdateNotificationFamily();

/// See also [updateNotification].
class UpdateNotificationFamily extends Family<AsyncValue<String>> {
  /// See also [updateNotification].
  const UpdateNotificationFamily();

  /// See also [updateNotification].
  UpdateNotificationProvider call(int status) {
    return UpdateNotificationProvider(status);
  }

  @override
  UpdateNotificationProvider getProviderOverride(
    covariant UpdateNotificationProvider provider,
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
  String? get name => r'updateNotificationProvider';
}

/// See also [updateNotification].
class UpdateNotificationProvider extends AutoDisposeFutureProvider<String> {
  /// See also [updateNotification].
  UpdateNotificationProvider(int status)
    : this._internal(
        (ref) => updateNotification(ref as UpdateNotificationRef, status),
        from: updateNotificationProvider,
        name: r'updateNotificationProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$updateNotificationHash,
        dependencies: UpdateNotificationFamily._dependencies,
        allTransitiveDependencies:
            UpdateNotificationFamily._allTransitiveDependencies,
        status: status,
      );

  UpdateNotificationProvider._internal(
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
    FutureOr<String> Function(UpdateNotificationRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateNotificationProvider._internal(
        (ref) => create(ref as UpdateNotificationRef),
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
    return _UpdateNotificationProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateNotificationProvider && other.status == status;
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
mixin UpdateNotificationRef on AutoDisposeFutureProviderRef<String> {
  /// The parameter `status` of this provider.
  int get status;
}

class _UpdateNotificationProviderElement
    extends AutoDisposeFutureProviderElement<String>
    with UpdateNotificationRef {
  _UpdateNotificationProviderElement(super.provider);

  @override
  int get status => (origin as UpdateNotificationProvider).status;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
