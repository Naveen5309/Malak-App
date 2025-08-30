// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_message.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getMessagesHash() => r'09ec8583a7f24f817348ca521b60e6744781a202';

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

/// See also [getMessages].
@ProviderFor(getMessages)
const getMessagesProvider = GetMessagesFamily();

/// See also [getMessages].
class GetMessagesFamily extends Family<AsyncValue<GetMessages>> {
  /// See also [getMessages].
  const GetMessagesFamily();

  /// See also [getMessages].
  GetMessagesProvider call(String? groupId, int isGroupMessage) {
    return GetMessagesProvider(groupId, isGroupMessage);
  }

  @override
  GetMessagesProvider getProviderOverride(
    covariant GetMessagesProvider provider,
  ) {
    return call(provider.groupId, provider.isGroupMessage);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'getMessagesProvider';
}

/// See also [getMessages].
class GetMessagesProvider extends AutoDisposeFutureProvider<GetMessages> {
  /// See also [getMessages].
  GetMessagesProvider(String? groupId, int isGroupMessage)
    : this._internal(
        (ref) => getMessages(ref as GetMessagesRef, groupId, isGroupMessage),
        from: getMessagesProvider,
        name: r'getMessagesProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$getMessagesHash,
        dependencies: GetMessagesFamily._dependencies,
        allTransitiveDependencies: GetMessagesFamily._allTransitiveDependencies,
        groupId: groupId,
        isGroupMessage: isGroupMessage,
      );

  GetMessagesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.groupId,
    required this.isGroupMessage,
  }) : super.internal();

  final String? groupId;
  final int isGroupMessage;

  @override
  Override overrideWith(
    FutureOr<GetMessages> Function(GetMessagesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetMessagesProvider._internal(
        (ref) => create(ref as GetMessagesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        groupId: groupId,
        isGroupMessage: isGroupMessage,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<GetMessages> createElement() {
    return _GetMessagesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetMessagesProvider &&
        other.groupId == groupId &&
        other.isGroupMessage == isGroupMessage;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, groupId.hashCode);
    hash = _SystemHash.combine(hash, isGroupMessage.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetMessagesRef on AutoDisposeFutureProviderRef<GetMessages> {
  /// The parameter `groupId` of this provider.
  String? get groupId;

  /// The parameter `isGroupMessage` of this provider.
  int get isGroupMessage;
}

class _GetMessagesProviderElement
    extends AutoDisposeFutureProviderElement<GetMessages>
    with GetMessagesRef {
  _GetMessagesProviderElement(super.provider);

  @override
  String? get groupId => (origin as GetMessagesProvider).groupId;
  @override
  int get isGroupMessage => (origin as GetMessagesProvider).isGroupMessage;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
