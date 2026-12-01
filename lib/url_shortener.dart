import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'url_shortener.g.dart';

/// URL を短くする偽のサービス
///
/// 実際のサービスの代わりに、URL から短い文字列を作るだけ
class FakeUrlShortener {
  String shorten(String url) {
    final code = url.hashCode.toUnsigned(32).toRadixString(36);
    return 'https://sho.rt/$code';
  }
}

@Riverpod(keepAlive: true)
FakeUrlShortener urlShortener(Ref ref) => FakeUrlShortener();
