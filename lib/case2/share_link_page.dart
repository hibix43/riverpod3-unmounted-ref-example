import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod3_unmounted_ref_example/case2/share_link_provider.dart';
import 'package:riverpod3_unmounted_ref_example/model.dart';

/// ケース2の記事詳細画面
///
/// 「リンクをコピー」を押すと、共有リンクを作ってクリップボードにコピーする
/// 共有リンクはボタンを押したときだけ必要なので、画面で見続けずに `ref.read(...future)` で読む
/// - 問題版：画面にいるままでも、コンソールに UnmountedRefException が出て、コピーされない
/// - 修正版：「コピーしました」と表示される
class ShareLinkPage extends ConsumerStatefulWidget {
  const ShareLinkPage({
    super.key,
    required this.articleId,
    required this.fixed,
  });

  final ArticleId articleId;

  /// true なら修正版、false なら問題版の Provider を読む
  final bool fixed;

  @override
  ConsumerState<ShareLinkPage> createState() => _ShareLinkPageState();
}

class _ShareLinkPageState extends ConsumerState<ShareLinkPage> {
  /// 共有リンクを作成中かどうか（作成中はボタンを押せなくする）
  bool _creating = false;

  Future<void> _copyShareLink() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _creating = true);
    try {
      final url = widget.fixed
          ? await ref.read(shareLinkFixedProvider(widget.articleId).future)
          : await ref.read(shareLinkProvider(widget.articleId).future);
      await Clipboard.setData(ClipboardData(text: url));
      messenger.showSnackBar(SnackBar(content: Text('コピーしました: $url')));
    } finally {
      // ここで見ているのは State（StatefulWidget）の mounted で、ref.mounted ではない
      if (mounted) setState(() => _creating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ケース2（${widget.fixed ? '修正版' : '問題版'}）')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 16,
            children: [
              Text('記事 ${widget.articleId.id}'),
              FilledButton.icon(
                onPressed: _creating ? null : _copyShareLink,
                icon: _creating
                    ? const SizedBox.square(
                        dimension: 24,
                        child: CircularProgressIndicator(),
                      )
                    : const Icon(Icons.link),
                label: Text(_creating ? '作成中…' : 'リンクをコピー'),
              ),
              const Text('「リンクをコピー」を押してください（この画面にいたままで再現します）'),
            ],
          ),
        ),
      ),
    );
  }
}
