import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod3_unmounted_ref_example/main.dart';

/// テスト用のクリップボード
///
/// テスト環境には本物のクリップボードがなく、`Clipboard.setData` が終わらない
/// その代わりに、コピーされた文字列を受け取る
class FakeClipboard {
  FakeClipboard(WidgetTester tester) {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          text = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );
  }

  /// 最後にコピーされた文字列
  String? text;
}

/// ホームからケース2の記事詳細画面を開く
///
/// ケース2はホームの上から2番目なので、2番目の「問題版」「修正版」ボタンを押す
Future<void> openShareLinkPage(
  WidgetTester tester, {
  required bool fixed,
}) async {
  await tester.tap(find.text(fixed ? '修正版' : '問題版').at(1));
  await tester.pumpAndSettle();
}

/// 「リンクをコピー」を押して、共有リンクができるまで待つ（画面はそのまま）
Future<void> tapCopyLink(WidgetTester tester) async {
  await tester.tap(find.text('リンクをコピー'));
  await tester.pump();
  expect(find.text('作成中…'), findsOneWidget);
  // ユーザーの取得（1500ms）と共有リンクの作成（1500ms）が終わるまで時間を進める
  await tester.pump(const Duration(seconds: 4));
}

void main() {
  // 問題版は UnmountedRefException で失敗する
  testWidgets('問題版（わざと失敗する）：画面にいたまま「リンクをコピー」を押すと UnmountedRefException', (
    tester,
  ) async {
    FakeClipboard(tester);
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await openShareLinkPage(tester, fixed: false);

    await tapCopyLink(tester);
  });

  testWidgets('修正版：画面にいたまま「リンクをコピー」を押しても、例外にならずコピーされる', (tester) async {
    final clipboard = FakeClipboard(tester);
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await openShareLinkPage(tester, fixed: true);

    await tapCopyLink(tester);

    expect(clipboard.text, startsWith('https://sho.rt/'));
    expect(find.textContaining('コピーしました'), findsOneWidget);
  });
}
