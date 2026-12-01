import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod3_unmounted_ref_example/case3/favorite_list_provider.dart';

/// ケース3のお気に入り一覧画面
///
/// 検索欄に続けて文字を打つと再現する（読み込み中にキーワードが変わるたびに起きる）
/// - 問題版：古い build で UnmountedRefException が起きるが、画面にもコンソールにも出ない
///   （VS Code のデバッガで「All Exceptions」を有効にすると止まる）
/// - 修正版：例外は起きない
///
/// どちらも画面の見た目は同じ
class FavoriteListPage extends ConsumerWidget {
  const FavoriteListPage({super.key, required this.fixed});

  /// true なら修正版、false なら問題版の Provider を使う
  final bool fixed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final articlesAsync = fixed
        ? ref.watch(favoriteListFixedProvider)
        : ref.watch(favoriteListProvider);
    final sort = ref.watch(favoriteSortProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('ケース3（${fixed ? '修正版' : '問題版'}）'),
        bottom: articlesAsync.isLoading
            ? const PreferredSize(
                preferredSize: Size.fromHeight(4),
                child: LinearProgressIndicator(),
              )
            : null,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: 'キーワードで絞り込む',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: ref.read(favoriteKeywordProvider.notifier).update,
            ),
            SegmentedButton<FavoriteSortOrder>(
              segments: [
                for (final order in FavoriteSortOrder.values)
                  ButtonSegment(value: order, label: Text(order.label)),
              ],
              selected: {sort},
              onSelectionChanged: (selected) => ref
                  .read(favoriteSortProvider.notifier)
                  .update(selected.first),
            ),
            const Text(
              '検索欄に続けて文字を打ってください。画面には何もエラーは出ません。'
              'VS Code のデバッガで「All Exceptions」を有効にすると、問題版では UnmountedRefException で止まります。',
            ),
            Expanded(
              child: switch (articlesAsync) {
                // 読み込み中でも、前の結果があれば表示しておく
                AsyncValue(:final value?) => ListView(
                  children: [
                    for (final article in value)
                      ListTile(title: Text(article.content)),
                  ],
                ),
                AsyncValue(:final error?) => Text('エラー: $error'),
                _ => const Center(child: CircularProgressIndicator()),
              },
            ),
          ],
        ),
      ),
    );
  }
}
