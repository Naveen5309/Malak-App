// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_comment.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$postCommentNotifierHash() =>
    r'24d7ce9d9fbb526112b04708c0cce62b96e396eb';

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

abstract class _$PostCommentNotifier
    extends BuildlessAutoDisposeAsyncNotifier<PaginationResponse<Comment>> {
  late final int feedId;

  FutureOr<PaginationResponse<Comment>> build(int feedId);
}

/// See also [PostCommentNotifier].
@ProviderFor(PostCommentNotifier)
const postCommentNotifierProvider = PostCommentNotifierFamily();

/// See also [PostCommentNotifier].
class PostCommentNotifierFamily
    extends Family<AsyncValue<PaginationResponse<Comment>>> {
  /// See also [PostCommentNotifier].
  const PostCommentNotifierFamily();

  /// See also [PostCommentNotifier].
  PostCommentNotifierProvider call(int feedId) {
    return PostCommentNotifierProvider(feedId);
  }

  @override
  PostCommentNotifierProvider getProviderOverride(
    covariant PostCommentNotifierProvider provider,
  ) {
    return call(provider.feedId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'postCommentNotifierProvider';
}

/// See also [PostCommentNotifier].
class PostCommentNotifierProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          PostCommentNotifier,
          PaginationResponse<Comment>
        > {
  /// See also [PostCommentNotifier].
  PostCommentNotifierProvider(int feedId)
    : this._internal(
        () => PostCommentNotifier()..feedId = feedId,
        from: postCommentNotifierProvider,
        name: r'postCommentNotifierProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$postCommentNotifierHash,
        dependencies: PostCommentNotifierFamily._dependencies,
        allTransitiveDependencies:
            PostCommentNotifierFamily._allTransitiveDependencies,
        feedId: feedId,
      );

  PostCommentNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.feedId,
  }) : super.internal();

  final int feedId;

  @override
  FutureOr<PaginationResponse<Comment>> runNotifierBuild(
    covariant PostCommentNotifier notifier,
  ) {
    return notifier.build(feedId);
  }

  @override
  Override overrideWith(PostCommentNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: PostCommentNotifierProvider._internal(
        () => create()..feedId = feedId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        feedId: feedId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<
    PostCommentNotifier,
    PaginationResponse<Comment>
  >
  createElement() {
    return _PostCommentNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PostCommentNotifierProvider && other.feedId == feedId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, feedId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PostCommentNotifierRef
    on AutoDisposeAsyncNotifierProviderRef<PaginationResponse<Comment>> {
  /// The parameter `feedId` of this provider.
  int get feedId;
}

class _PostCommentNotifierProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          PostCommentNotifier,
          PaginationResponse<Comment>
        >
    with PostCommentNotifierRef {
  _PostCommentNotifierProviderElement(super.provider);

  @override
  int get feedId => (origin as PostCommentNotifierProvider).feedId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
