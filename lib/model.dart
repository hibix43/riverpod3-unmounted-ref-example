// わかりやすさのために UserId と ArticleId を String の拡張型として定義する

extension type UserId(String id) {}

extension type ArticleId(String id) {}

class Article {
  const Article({required this.id, required this.content});

  final ArticleId id;
  final String content;
}

class UserFavorites {
  const UserFavorites({required this.userId, required this.articleIds});

  final UserId userId;
  final List<ArticleId> articleIds;
}
