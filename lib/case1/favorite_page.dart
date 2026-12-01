import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod3_unmounted_ref_example/case1/favorite_provider.dart';
import 'package:riverpod3_unmounted_ref_example/model.dart';

/// ケース1の記事詳細画面
///
/// お気に入りボタンを押して、保存中（ボタンが押せない間）に前の画面に戻ると再現する
/// - 問題版：コンソールに UnmountedRefException が出る（保存はされる）
/// - 修正版：例外は出ない
///
/// 保存が終わるまで画面にいれば、どちらも問題は起きない
class FavoritePage extends ConsumerStatefulWidget {
  const FavoritePage({super.key, required this.articleId, required this.fixed});

  final ArticleId articleId;

  /// true なら修正版、false なら問題版のメソッドを呼ぶ
  final bool fixed;

  @override
  ConsumerState<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends ConsumerState<FavoritePage> {
  /// 保存中かどうか（保存中はボタンを押せなくする）
  bool _saving = false;

  Future<void> _toggleFavorite() async {
    setState(() => _saving = true);
    try {
      final notifier = ref.read(
        articleFavoriteProvider(widget.articleId).notifier,
      );
      if (widget.fixed) {
        await notifier.toggleFavoriteFixed();
      } else {
        await notifier.toggleFavorite();
      }
    } finally {
      // 保存中に前の画面に戻ると、この画面は破棄されているので setState しない
      // ここで見ているのは State（StatefulWidget）の mounted で、ref.mounted ではない
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoriteAsync = ref.watch(articleFavoriteProvider(widget.articleId));

    return Scaffold(
      appBar: AppBar(title: Text('ケース1（${widget.fixed ? '修正版' : '問題版'}）')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 16,
            children: [
              Text('記事 ${widget.articleId.id}'),
              switch (favoriteAsync) {
                AsyncData(:final value) => FilledButton.icon(
                  onPressed: _saving ? null : _toggleFavorite,
                  icon: switch ((_saving, value)) {
                    (true, _) => SizedBox.square(
                      dimension: 24,
                      child: CircularProgressIndicator(),
                    ),
                    (false, true) => const Icon(Icons.star),
                    (false, false) => const Icon(Icons.star_border),
                  },
                  label: switch ((_saving, value)) {
                    (true, _) => const Text('保存中…'),
                    (false, true) => const Text('お気に入り解除'),
                    (false, false) => const Text('お気に入り'),
                  },
                ),
                AsyncError(:final error) => Text('エラー: $error'),
                _ => const CircularProgressIndicator(),
              },
              if (!favoriteAsync.isLoading)
                const Text('お気に入りボタンを押して、保存中に前の画面に戻ってください'),
            ],
          ),
        ),
      ),
    );
  }
}
