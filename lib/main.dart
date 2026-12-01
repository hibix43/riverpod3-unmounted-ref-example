import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod3_unmounted_ref_example/case1/favorite_page.dart';
import 'package:riverpod3_unmounted_ref_example/case2/share_link_page.dart';
import 'package:riverpod3_unmounted_ref_example/case3/favorite_list_page.dart';
import 'package:riverpod3_unmounted_ref_example/model.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UnmountedRefException サンプル',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        filledButtonTheme: const FilledButtonThemeData(
          style: ButtonStyle(
            minimumSize: WidgetStatePropertyAll(Size(120, 48)),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

/// ホーム：ケースと、問題版・修正版を選ぶメニュー
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final articleId = ArticleId('1');

    return Scaffold(
      appBar: AppBar(title: const Text('UnmountedRefException サンプル')),
      body: ListView(
        children: [
          _CaseSection(
            title: 'ケース1：お気に入りの切り替え',
            description: 'お気に入りボタンを押して、保存中に前の画面に戻る',
            pageBuilder: (fixed) =>
                FavoritePage(articleId: articleId, fixed: fixed),
          ),
          _CaseSection(
            title: 'ケース2：共有リンクのコピー',
            description: '「リンクをコピー」を押す',
            pageBuilder: (fixed) =>
                ShareLinkPage(articleId: articleId, fixed: fixed),
          ),
          _CaseSection(
            title: 'ケース3：お気に入り一覧の絞り込み',
            description: '検索欄に続けて文字を打つ',
            pageBuilder: (fixed) => FavoriteListPage(fixed: fixed),
          ),
        ],
      ),
    );
  }
}

/// 1つのケースの見出しと、問題版・修正版のボタン
class _CaseSection extends StatelessWidget {
  const _CaseSection({
    required this.title,
    required this.description,
    required this.pageBuilder,
  });

  final String title;
  final String description;
  final Widget Function(bool fixed) pageBuilder;

  @override
  Widget build(BuildContext context) {
    void open(bool fixed) {
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => pageBuilder(fixed)));
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          Text(description),
          const SizedBox(height: 8),
          Row(
            children: [
              FilledButton(
                onPressed: () => open(false),
                child: const Text('問題版'),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: () => open(true),
                child: const Text('修正版'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
