import 'package:riverpod3_unmounted_ref_example/model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api.g.dart';

final _sampleArticles = [
  Article(id: ArticleId('1'), content: 'Riverpod3.x移行入門'),
  Article(id: ArticleId('2'), content: 'Flutterにおけるアーキテクチャの設計理論'),
  Article(id: ArticleId('3'), content: 'プログラミング言語Dartの新機能完全解説'),
];

class _FakeDatabase {
  /// ケース3のお気に入り一覧が空にならないよう、user-1 は記事 3・2 をこの順にお気に入り済みにしておく
  /// （記事 1 はケース1・2で使うので、お気に入りにしない）
  final Map<UserId, Set<ArticleId>> _userFavorites = {
    UserId('user-1'): {ArticleId('3'), ArticleId('2')},
  };

  bool isFavorite(UserId userId, ArticleId articleId) {
    return _userFavorites[userId]?.contains(articleId) ?? false;
  }

  /// お気に入りにした順に返す
  Set<ArticleId> favoriteIds(UserId userId) => _userFavorites[userId] ?? {};

  void setFavorite(UserId userId, ArticleId articleId, bool isFavorite) {
    if (isFavorite) {
      _userFavorites.putIfAbsent(userId, () => {}).add(articleId);
    } else {
      _userFavorites[userId]?.remove(articleId);
    }
  }
}

class FakeApiClient {
  FakeApiClient({this.latencyMs = 1500});

  final int latencyMs;
  final _FakeDatabase _database = _FakeDatabase();

  /// ログイン中のユーザーの ID を取得する
  Future<UserId> fetchMe() async {
    await Future.delayed(Duration(milliseconds: latencyMs));
    return UserId('user-1');
  }

  Future<bool> fetchFavorite({
    required ArticleId articleId,
    required UserId userId,
  }) async {
    await Future.delayed(Duration(milliseconds: latencyMs));
    final article = _sampleArticles.firstWhere(
      (article) => article.id == articleId,
      orElse: () => throw Exception('Article not found'),
    );
    return _database.isFavorite(userId, article.id);
  }

  Future<void> setFavorite({
    required ArticleId articleId,
    required UserId userId,
    required bool isFavorite,
  }) async {
    await Future.delayed(Duration(milliseconds: latencyMs));
    final article = _sampleArticles.firstWhere(
      (article) => article.id == articleId,
      orElse: () => throw Exception('Article not found'),
    );
    _database.setFavorite(userId, article.id, isFavorite);
  }

  /// [userId] のユーザーのお気に入りの記事のうち、[keyword] を含むものを、お気に入りにした順に返す
  ///
  /// [keyword] が空なら、すべて返す
  Future<List<Article>> fetchFavoriteArticles({
    required UserId userId,
    required String keyword,
  }) async {
    await Future.delayed(Duration(milliseconds: latencyMs));
    return [
      for (final id in _database.favoriteIds(userId))
        _sampleArticles.firstWhere((article) => article.id == id),
    ].where((article) => article.content.contains(keyword)).toList();
  }

  /// [userId] のユーザーが [articleId] の記事を共有するためのリンクを発行する
  Future<String> createShareLink({
    required ArticleId articleId,
    required UserId userId,
  }) async {
    await Future.delayed(Duration(milliseconds: latencyMs));
    final article = _sampleArticles.firstWhere(
      (article) => article.id == articleId,
      orElse: () => throw Exception('Article not found'),
    );
    return 'https://example.com/articles/${article.id}?ref=$userId';
  }
}

@Riverpod(keepAlive: true)
FakeApiClient apiClient(Ref ref) => FakeApiClient();
