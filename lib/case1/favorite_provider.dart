import 'package:riverpod3_unmounted_ref_example/api.dart';
import 'package:riverpod3_unmounted_ref_example/current_user_provider.dart';
import 'package:riverpod3_unmounted_ref_example/model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'favorite_provider.g.dart';

/// ケース1：お気に入りの切り替え
///
/// 記事のお気に入り状態を持ち、切り替える Notifier
/// autoDispose なので、記事詳細画面を閉じると破棄される
@riverpod
class ArticleFavorite extends _$ArticleFavorite {
  @override
  Future<bool> build(ArticleId articleId) async {
    final api = ref.watch(apiClientProvider);
    final userId = await ref.watch(currentUserIdProvider.future);
    return api.fetchFavorite(articleId: articleId, userId: userId);
  }

  /// 問題版
  ///
  /// 保存を待っている間に画面を閉じると、Notifier が破棄される
  /// 保存はされるが、そのあとの `state =` で UnmountedRefException になる
  Future<void> toggleFavorite() async {
    final api = ref.read(apiClientProvider);
    final newValue = !state.requireValue;
    // currentUserIdProvider は keepAlive（アプリ全体で保持）であるため、取得は一瞬で完結し、ここでは問題にならない
    final userId = await ref.read(currentUserIdProvider.future);
    await api.setFavorite(
      articleId: articleId,
      userId: userId,
      isFavorite: newValue,
    );
    // 画面を閉じると Notifier が破棄されるため、ここで UnmountedRefException になる
    state = AsyncData(newValue);
  }

  /// 修正版
  ///
  /// `await` の後に `state` を触る前に、`ref.mounted` を確認する
  Future<void> toggleFavoriteFixed() async {
    final api = ref.read(apiClientProvider);
    final newValue = !state.requireValue;
    final userId = await ref.read(currentUserIdProvider.future);
    await api.setFavorite(
      articleId: articleId,
      userId: userId,
      isFavorite: newValue,
    );
    if (!ref.mounted) return;
    state = AsyncData(newValue);
  }
}
