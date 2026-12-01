import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod3_unmounted_ref_example/main.dart';

/// ホームからケース1の記事詳細画面を開き、読み込みが終わるまで待つ
///
/// ケース1はホームの一番上なので、最初の「問題版」「修正版」ボタンを押す
Future<void> openFavoritePage(
  WidgetTester tester, {
  required bool fixed,
}) async {
  await tester.tap(find.text(fixed ? '修正版' : '問題版').first);
  await tester.pumpAndSettle();
}

/// お気に入りボタンを押して、保存中に前の画面に戻り、保存が終わるまで待つ
Future<void> tapFavoriteAndGoBack(WidgetTester tester) async {
  await tester.tap(find.text('お気に入り'));
  await tester.pump();
  expect(find.text('保存中…'), findsOneWidget);
  await tester.pageBack(); // 保存中に前の画面に戻る
  await tester.pumpAndSettle();
  // API の遅延（1500ms）は戻るアニメーションより長いので、ここではまだ保存中
  // 保存が終わるまで時間を進める
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  // 問題版は UnmountedRefException で失敗する
  testWidgets('問題版（わざと失敗する）：お気に入りボタンを押して、保存中に前の画面に戻ると UnmountedRefException', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await openFavoritePage(tester, fixed: false);

    await tapFavoriteAndGoBack(tester);
  });

  testWidgets('修正版：お気に入りボタンを押して、保存中に前の画面に戻っても、例外にならず保存される', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await openFavoritePage(tester, fixed: true);

    await tapFavoriteAndGoBack(tester);

    // もう一度開くと、保存されている
    await openFavoritePage(tester, fixed: true);
    expect(find.text('お気に入り解除'), findsOneWidget);
  });
}
