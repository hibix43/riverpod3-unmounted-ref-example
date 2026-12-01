// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_link_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 問題版
///
/// 共有リンクを作るのを待っている間に破棄される
/// そのあとの `ref.watch(urlShortenerProvider)` で UnmountedRefException になる

@ProviderFor(shareLink)
final shareLinkProvider = ShareLinkFamily._();

/// 問題版
///
/// 共有リンクを作るのを待っている間に破棄される
/// そのあとの `ref.watch(urlShortenerProvider)` で UnmountedRefException になる

final class ShareLinkProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  /// 問題版
  ///
  /// 共有リンクを作るのを待っている間に破棄される
  /// そのあとの `ref.watch(urlShortenerProvider)` で UnmountedRefException になる
  ShareLinkProvider._({
    required ShareLinkFamily super.from,
    required ArticleId super.argument,
  }) : super(
         retry: null,
         name: r'shareLinkProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shareLinkHash();

  @override
  String toString() {
    return r'shareLinkProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    final argument = this.argument as ArticleId;
    return shareLink(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ShareLinkProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shareLinkHash() => r'62635388c7265371c900abcabd03ad3bf0bbb521';

/// 問題版
///
/// 共有リンクを作るのを待っている間に破棄される
/// そのあとの `ref.watch(urlShortenerProvider)` で UnmountedRefException になる

final class ShareLinkFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<String>, ArticleId> {
  ShareLinkFamily._()
    : super(
        retry: null,
        name: r'shareLinkProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 問題版
  ///
  /// 共有リンクを作るのを待っている間に破棄される
  /// そのあとの `ref.watch(urlShortenerProvider)` で UnmountedRefException になる

  ShareLinkProvider call(ArticleId articleId) =>
      ShareLinkProvider._(argument: articleId, from: this);

  @override
  String toString() => r'shareLinkProvider';
}

/// 修正版
///
/// `ref` は最初の `await` より前に使う

@ProviderFor(shareLinkFixed)
final shareLinkFixedProvider = ShareLinkFixedFamily._();

/// 修正版
///
/// `ref` は最初の `await` より前に使う

final class ShareLinkFixedProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  /// 修正版
  ///
  /// `ref` は最初の `await` より前に使う
  ShareLinkFixedProvider._({
    required ShareLinkFixedFamily super.from,
    required ArticleId super.argument,
  }) : super(
         retry: null,
         name: r'shareLinkFixedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shareLinkFixedHash();

  @override
  String toString() {
    return r'shareLinkFixedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    final argument = this.argument as ArticleId;
    return shareLinkFixed(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ShareLinkFixedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shareLinkFixedHash() => r'24bbc346ea96bcfcb03d76b93fa215b480f3add4';

/// 修正版
///
/// `ref` は最初の `await` より前に使う

final class ShareLinkFixedFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<String>, ArticleId> {
  ShareLinkFixedFamily._()
    : super(
        retry: null,
        name: r'shareLinkFixedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 修正版
  ///
  /// `ref` は最初の `await` より前に使う

  ShareLinkFixedProvider call(ArticleId articleId) =>
      ShareLinkFixedProvider._(argument: articleId, from: this);

  @override
  String toString() => r'shareLinkFixedProvider';
}
