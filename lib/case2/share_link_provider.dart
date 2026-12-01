import 'package:riverpod3_unmounted_ref_example/api.dart';
import 'package:riverpod3_unmounted_ref_example/current_user_provider.dart';
import 'package:riverpod3_unmounted_ref_example/model.dart';
import 'package:riverpod3_unmounted_ref_example/url_shortener.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'share_link_provider.g.dart';

// ケース2：共有リンクのコピー
//
// 記事の共有リンクを作り、短縮URLにして返す
// 画面はボタンを押したときに `ref.read(...future)` で読むだけで、見続けていない
// autoDispose なので、読まれた直後に破棄される（画面にいても）

/// 問題版
///
/// 共有リンクを作るのを待っている間に破棄される
/// そのあとの `ref.watch(urlShortenerProvider)` で UnmountedRefException になる
@riverpod
Future<String> shareLink(Ref ref, ArticleId articleId) async {
  final api = ref.watch(apiClientProvider);
  // この後、次の await が終わるまで ref を使わないので、ここでは問題にならない
  final userId = await ref.watch(currentUserIdProvider.future);
  final url = await api.createShareLink(articleId: articleId, userId: userId);
  // await で待っている間に破棄されるため、ここで UnmountedRefException になる
  // urlShortenerProvider は keepAlive だが、使えなくなるのは shareLinkProvider の ref なので関係ない
  final shortener = ref.watch(urlShortenerProvider);
  return shortener.shorten(url);
}

/// 修正版
///
/// `ref` は最初の `await` より前に使う
@riverpod
Future<String> shareLinkFixed(Ref ref, ArticleId articleId) async {
  final api = ref.watch(apiClientProvider);
  final shortener = ref.watch(urlShortenerProvider);
  final userId = await ref.watch(currentUserIdProvider.future);
  final url = await api.createShareLink(articleId: articleId, userId: userId);
  return shortener.shorten(url);
}
