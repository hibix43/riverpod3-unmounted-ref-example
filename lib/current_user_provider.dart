import 'package:riverpod3_unmounted_ref_example/api.dart';
import 'package:riverpod3_unmounted_ref_example/model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_user_provider.g.dart';

/// ログイン中のユーザーの ID
///
/// ログイン中のユーザーはアプリ全体で使うので keepAlive にする
@Riverpod(keepAlive: true)
Future<UserId> currentUserId(Ref ref) {
  final api = ref.watch(apiClientProvider);
  return api.fetchMe();
}
