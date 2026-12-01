// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ケース1：お気に入りの切り替え
///
/// 記事のお気に入り状態を持ち、切り替える Notifier
/// autoDispose なので、記事詳細画面を閉じると破棄される

@ProviderFor(ArticleFavorite)
final articleFavoriteProvider = ArticleFavoriteFamily._();

/// ケース1：お気に入りの切り替え
///
/// 記事のお気に入り状態を持ち、切り替える Notifier
/// autoDispose なので、記事詳細画面を閉じると破棄される
final class ArticleFavoriteProvider
    extends $AsyncNotifierProvider<ArticleFavorite, bool> {
  /// ケース1：お気に入りの切り替え
  ///
  /// 記事のお気に入り状態を持ち、切り替える Notifier
  /// autoDispose なので、記事詳細画面を閉じると破棄される
  ArticleFavoriteProvider._({
    required ArticleFavoriteFamily super.from,
    required ArticleId super.argument,
  }) : super(
         retry: null,
         name: r'articleFavoriteProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$articleFavoriteHash();

  @override
  String toString() {
    return r'articleFavoriteProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ArticleFavorite create() => ArticleFavorite();

  @override
  bool operator ==(Object other) {
    return other is ArticleFavoriteProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$articleFavoriteHash() => r'70a0177c6b529da73dc2bf13e21bd950187cbf52';

/// ケース1：お気に入りの切り替え
///
/// 記事のお気に入り状態を持ち、切り替える Notifier
/// autoDispose なので、記事詳細画面を閉じると破棄される

final class ArticleFavoriteFamily extends $Family
    with
        $ClassFamilyOverride<
          ArticleFavorite,
          AsyncValue<bool>,
          bool,
          FutureOr<bool>,
          ArticleId
        > {
  ArticleFavoriteFamily._()
    : super(
        retry: null,
        name: r'articleFavoriteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// ケース1：お気に入りの切り替え
  ///
  /// 記事のお気に入り状態を持ち、切り替える Notifier
  /// autoDispose なので、記事詳細画面を閉じると破棄される

  ArticleFavoriteProvider call(ArticleId articleId) =>
      ArticleFavoriteProvider._(argument: articleId, from: this);

  @override
  String toString() => r'articleFavoriteProvider';
}

/// ケース1：お気に入りの切り替え
///
/// 記事のお気に入り状態を持ち、切り替える Notifier
/// autoDispose なので、記事詳細画面を閉じると破棄される

abstract class _$ArticleFavorite extends $AsyncNotifier<bool> {
  late final _$args = ref.$arg as ArticleId;
  ArticleId get articleId => _$args;

  FutureOr<bool> build(ArticleId articleId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
