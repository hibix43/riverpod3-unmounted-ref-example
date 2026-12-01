// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 入力中のキーワード
///
/// 画面を離れたら入力をリセットしたいので autoDispose のままにする

@ProviderFor(FavoriteKeyword)
final favoriteKeywordProvider = FavoriteKeywordProvider._();

/// 入力中のキーワード
///
/// 画面を離れたら入力をリセットしたいので autoDispose のままにする
final class FavoriteKeywordProvider
    extends $NotifierProvider<FavoriteKeyword, String> {
  /// 入力中のキーワード
  ///
  /// 画面を離れたら入力をリセットしたいので autoDispose のままにする
  FavoriteKeywordProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoriteKeywordProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoriteKeywordHash();

  @$internal
  @override
  FavoriteKeyword create() => FavoriteKeyword();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$favoriteKeywordHash() => r'59ea1cde710f2d99b367f786f3c2e62c0830d00a';

/// 入力中のキーワード
///
/// 画面を離れたら入力をリセットしたいので autoDispose のままにする

abstract class _$FavoriteKeyword extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 選んでいる並び順
///
/// 画面を離れても選んだ並び順を覚えておくので keepAlive にする

@ProviderFor(FavoriteSort)
final favoriteSortProvider = FavoriteSortProvider._();

/// 選んでいる並び順
///
/// 画面を離れても選んだ並び順を覚えておくので keepAlive にする
final class FavoriteSortProvider
    extends $NotifierProvider<FavoriteSort, FavoriteSortOrder> {
  /// 選んでいる並び順
  ///
  /// 画面を離れても選んだ並び順を覚えておくので keepAlive にする
  FavoriteSortProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoriteSortProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoriteSortHash();

  @$internal
  @override
  FavoriteSort create() => FavoriteSort();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FavoriteSortOrder value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FavoriteSortOrder>(value),
    );
  }
}

String _$favoriteSortHash() => r'79a3a27a20570e2d51b143de1ce142d6e9ec80ac';

/// 選んでいる並び順
///
/// 画面を離れても選んだ並び順を覚えておくので keepAlive にする

abstract class _$FavoriteSort extends $Notifier<FavoriteSortOrder> {
  FavoriteSortOrder build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FavoriteSortOrder, FavoriteSortOrder>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FavoriteSortOrder, FavoriteSortOrder>,
              FavoriteSortOrder,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 問題版
///
/// 取得を待っている間にキーワードが変わると、build がやり直される
/// やり直す前の古い build は、そのあとの `ref.watch(favoriteSortProvider)` で UnmountedRefException になる
/// Riverpod が古い build の結果を例外ごと捨てるので、画面には何も出ない

@ProviderFor(favoriteList)
final favoriteListProvider = FavoriteListProvider._();

/// 問題版
///
/// 取得を待っている間にキーワードが変わると、build がやり直される
/// やり直す前の古い build は、そのあとの `ref.watch(favoriteSortProvider)` で UnmountedRefException になる
/// Riverpod が古い build の結果を例外ごと捨てるので、画面には何も出ない

final class FavoriteListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Article>>,
          List<Article>,
          FutureOr<List<Article>>
        >
    with $FutureModifier<List<Article>>, $FutureProvider<List<Article>> {
  /// 問題版
  ///
  /// 取得を待っている間にキーワードが変わると、build がやり直される
  /// やり直す前の古い build は、そのあとの `ref.watch(favoriteSortProvider)` で UnmountedRefException になる
  /// Riverpod が古い build の結果を例外ごと捨てるので、画面には何も出ない
  FavoriteListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoriteListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoriteListHash();

  @$internal
  @override
  $FutureProviderElement<List<Article>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Article>> create(Ref ref) {
    return favoriteList(ref);
  }
}

String _$favoriteListHash() => r'231f0184479423a19625b39a11e2ce897af23903';

/// 修正版
///
/// `ref` は最初の `await` より前に使う

@ProviderFor(favoriteListFixed)
final favoriteListFixedProvider = FavoriteListFixedProvider._();

/// 修正版
///
/// `ref` は最初の `await` より前に使う

final class FavoriteListFixedProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Article>>,
          List<Article>,
          FutureOr<List<Article>>
        >
    with $FutureModifier<List<Article>>, $FutureProvider<List<Article>> {
  /// 修正版
  ///
  /// `ref` は最初の `await` より前に使う
  FavoriteListFixedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoriteListFixedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoriteListFixedHash();

  @$internal
  @override
  $FutureProviderElement<List<Article>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Article>> create(Ref ref) {
    return favoriteListFixed(ref);
  }
}

String _$favoriteListFixedHash() => r'acec9b180fc707b2c5bfee53ad68bcfbd319bfe5';
