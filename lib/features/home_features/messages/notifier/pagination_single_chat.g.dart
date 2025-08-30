// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_single_chat.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$singleChatNotifierHash() =>
    r'6cf89fe13cce1727d5b51efb40b82a35a5e1773f';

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

abstract class _$SingleChatNotifier
    extends BuildlessAutoDisposeAsyncNotifier<PaginationResponse<User>> {
  late final int userId;

  FutureOr<PaginationResponse<User>> build(int userId);
}

/// See also [SingleChatNotifier].
@ProviderFor(SingleChatNotifier)
const singleChatNotifierProvider = SingleChatNotifierFamily();

/// See also [SingleChatNotifier].
class SingleChatNotifierFamily
    extends Family<AsyncValue<PaginationResponse<User>>> {
  /// See also [SingleChatNotifier].
  const SingleChatNotifierFamily();

  /// See also [SingleChatNotifier].
  SingleChatNotifierProvider call(int userId) {
    return SingleChatNotifierProvider(userId);
  }

  @override
  SingleChatNotifierProvider getProviderOverride(
    covariant SingleChatNotifierProvider provider,
  ) {
    return call(provider.userId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'singleChatNotifierProvider';
}

/// See also [SingleChatNotifier].
class SingleChatNotifierProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          SingleChatNotifier,
          PaginationResponse<User>
        > {
  /// See also [SingleChatNotifier].
  SingleChatNotifierProvider(int userId)
    : this._internal(
        () => SingleChatNotifier()..userId = userId,
        from: singleChatNotifierProvider,
        name: r'singleChatNotifierProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$singleChatNotifierHash,
        dependencies: SingleChatNotifierFamily._dependencies,
        allTransitiveDependencies:
            SingleChatNotifierFamily._allTransitiveDependencies,
        userId: userId,
      );

  SingleChatNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
  }) : super.internal();

  final int userId;

  @override
  FutureOr<PaginationResponse<User>> runNotifierBuild(
    covariant SingleChatNotifier notifier,
  ) {
    return notifier.build(userId);
  }

  @override
  Override overrideWith(SingleChatNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: SingleChatNotifierProvider._internal(
        () => create()..userId = userId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<
    SingleChatNotifier,
    PaginationResponse<User>
  >
  createElement() {
    return _SingleChatNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SingleChatNotifierProvider && other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SingleChatNotifierRef
    on AutoDisposeAsyncNotifierProviderRef<PaginationResponse<User>> {
  /// The parameter `userId` of this provider.
  int get userId;
}

class _SingleChatNotifierProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          SingleChatNotifier,
          PaginationResponse<User>
        >
    with SingleChatNotifierRef {
  _SingleChatNotifierProviderElement(super.provider);

  @override
  int get userId => (origin as SingleChatNotifierProvider).userId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
