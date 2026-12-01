import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod3_unmounted_ref_example/main.dart';

// ケース3の例外は、Riverpod が古い build の結果ごと捨てるので、テストからは見えない
// そのため問題版のテストも失敗しない（ケース1・2とは違い、わざと失敗させることができない）
// このテストは「問題版でも画面は正常に見える」こと、つまり例外が見えないことを確かめる
// 例外が起きていることは、VS Code のデバッガで「All Exceptions」を有効にすると確かめられる

/// ホームからケース3のお気に入り一覧画面を開き、読み込みが終わるまで待つ
///
/// ケース3はホームの上から3番目なので、3番目の「問題版」「修正版」ボタンを押す
Future<void> openFavoriteListPage(
  WidgetTester tester, {
  required bool fixed,
}) async {
  await tester.tap(find.text(fixed ? '修正版' : '問題版').at(2));
  await tester.pumpAndSettle();
}

/// 検索欄に「Dart」を1文字ずつ打つ
///
/// 1文字打つたびに、前の文字での取得（1500ms）が終わる前に次の文字を打つ
Future<void> typeKeyword(WidgetTester tester) async {
  const keyword = 'Dart';
  for (var i = 1; i <= keyword.length; i++) {
    await tester.enterText(find.byType(TextField), keyword.substring(0, i));
    await tester.pump(const Duration(milliseconds: 300));
  }
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('問題版：検索欄に続けて文字を打つと、古い build で例外が起きるが、画面は正常に見える', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await openFavoriteListPage(tester, fixed: false);

    await typeKeyword(tester);

    expect(find.text('プログラミング言語Dartの新機能完全解説'), findsOneWidget);
    expect(find.text('Flutterにおけるアーキテクチャの設計理論'), findsNothing);
  });

  testWidgets('修正版：検索欄に続けて文字を打っても、例外は起きず、画面は正常に見える', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await openFavoriteListPage(tester, fixed: true);

    await typeKeyword(tester);

    expect(find.text('プログラミング言語Dartの新機能完全解説'), findsOneWidget);
    expect(find.text('Flutterにおけるアーキテクチャの設計理論'), findsNothing);
  });
}
