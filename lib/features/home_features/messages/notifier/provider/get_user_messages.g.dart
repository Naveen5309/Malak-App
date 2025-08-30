// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_messages.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getUserMessagesHash() => r'273e5e71bc5a1245bb1aa6fdb29e3ac96f649ce6';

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

/// See also [getUserMessages].
@ProviderFor(getUserMessages)
const getUserMessagesProvider = GetUserMessagesFamily();

/// See also [getUserMessages].
class GetUserMessagesFamily extends Family<AsyncValue<GetUserMessages>> {
  /// See also [getUserMessages].
  const GetUserMessagesFamily();

  /// See also [getUserMessages].
  GetUserMessagesProvider call(int userId, int isGroupMessage) {
    return GetUserMessagesProvider(userId, isGroupMessage);
  }

  @override
  GetUserMessagesProvider getProviderOverride(
    covariant GetUserMessagesProvider provider,
  ) {
    return call(provider.userId, provider.isGroupMessage);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'getUserMessagesProvider';
}

/// See also [getUserMessages].
class GetUserMessagesProvider
    extends AutoDisposeFutureProvider<GetUserMessages> {
  /// See also [getUserMessages].
  GetUserMessagesProvider(int userId, int isGroupMessage)
    : this._internal(
        (ref) =>
            getUserMessages(ref as GetUserMessagesRef, userId, isGroupMessage),
        from: getUserMessagesProvider,
        name: r'getUserMessagesProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$getUserMessagesHash,
        dependencies: GetUserMessagesFamily._dependencies,
        allTransitiveDependencies:
            GetUserMessagesFamily._allTransitiveDependencies,
        userId: userId,
        isGroupMessage: isGroupMessage,
      );

  GetUserMessagesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.isGroupMessage,
  }) : super.internal();

  final int userId;
  final int isGroupMessage;

  @override
  Override overrideWith(
    FutureOr<GetUserMessages> Function(GetUserMessagesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetUserMessagesProvider._internal(
        (ref) => create(ref as GetUserMessagesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        isGroupMessage: isGroupMessage,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<GetUserMessages> createElement() {
    return _GetUserMessagesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUserMessagesProvider &&
        other.userId == userId &&
        other.isGroupMessage == isGroupMessage;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, isGroupMessage.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetUserMessagesRef on AutoDisposeFutureProviderRef<GetUserMessages> {
  /// The parameter `userId` of this provider.
  int get userId;

  /// The parameter `isGroupMessage` of this provider.
  int get isGroupMessage;
}

class _GetUserMessagesProviderElement
    extends AutoDisposeFutureProviderElement<GetUserMessages>
    with GetUserMessagesRef {
  _GetUserMessagesProviderElement(super.provider);

  @override
  int get userId => (origin as GetUserMessagesProvider).userId;
  @override
  int get isGroupMessage => (origin as GetUserMessagesProvider).isGroupMessage;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
