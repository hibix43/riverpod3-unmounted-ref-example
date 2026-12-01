import 'package:riverpod3_unmounted_ref_example/api.dart';
import 'package:riverpod3_unmounted_ref_example/current_user_provider.dart';
import 'package:riverpod3_unmounted_ref_example/model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'favorite_list_provider.g.dart';

// ケース3：お気に入り一覧の絞り込み
//
// 入力したキーワードでお気に入りの記事を絞り込み、選んでいる並び順に並べて返す
// 取得を待っている間にキーワードが変わると、build がやり直される（作り直し）

/// 入力中のキーワード
///
/// 画面を離れたら入力をリセットしたいので autoDispose のままにする
@riverpod
class FavoriteKeyword extends _$FavoriteKeyword {
  @override
  String build() => '';

  void update(String keyword) => state = keyword;
}

/// お気に入り一覧の並び順
enum FavoriteSortOrder {
  added('追加した順'),
  title('タイトル順');

  const FavoriteSortOrder(this.label);

  final String label;

  List<Article> apply(List<Article> articles) => switch (this) {
    FavoriteSortOrder.added => articles,
    FavoriteSortOrder.title =>
      articles..sort((a, b) => a.content.compareTo(b.content)),
  };
}

/// 選んでいる並び順
///
/// 画面を離れても選んだ並び順を覚えておくので keepAlive にする
@Riverpod(keepAlive: true)
class FavoriteSort extends _$FavoriteSort {
  @override
  FavoriteSortOrder build() => FavoriteSortOrder.added;

  void update(FavoriteSortOrder order) => state = order;
}

/// 問題版
///
/// 取得を待っている間にキーワードが変わると、build がやり直される
/// やり直す前の古い build は、そのあとの `ref.watch(favoriteSortProvider)` で UnmountedRefException になる
/// Riverpod が古い build の結果を例外ごと捨てるので、画面には何も出ない
@riverpod
Future<List<Article>> favoriteList(Ref ref) async {
  final api = ref.watch(apiClientProvider);
  // キーワードは API に渡すので、await の前に watch する。入力が変わると build がやり直される
  final keyword = ref.watch(favoriteKeywordProvider);
  // この後、次の await が終わるまで ref を使わないので、ここでは問題にならない
  final userId = await ref.watch(currentUserIdProvider.future);
  final articles = await api.fetchFavoriteArticles(
    userId: userId,
    keyword: keyword,
  );
  // fetchFavoriteArticles の間にキーワードが変わると、古い build はここで UnmountedRefException になる
  final sort = ref.watch(favoriteSortProvider);
  return sort.apply(articles);
}

/// 修正版
///
/// `ref` は最初の `await` より前に使う
@riverpod
Future<List<Article>> favoriteListFixed(Ref ref) async {
  final api = ref.watch(apiClientProvider);
  final keyword = ref.watch(favoriteKeywordProvider);
  final sort = ref.watch(favoriteSortProvider);
  final userId = await ref.watch(currentUserIdProvider.future);
  final articles = await api.fetchFavoriteArticles(
    userId: userId,
    keyword: keyword,
  );
  return sort.apply(articles);
}
