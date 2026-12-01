// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ログイン中のユーザーの ID
///
/// ログイン中のユーザーはアプリ全体で使うので keepAlive にする

@ProviderFor(currentUserId)
final currentUserIdProvider = CurrentUserIdProvider._();

/// ログイン中のユーザーの ID
///
/// ログイン中のユーザーはアプリ全体で使うので keepAlive にする

final class CurrentUserIdProvider
    extends $FunctionalProvider<AsyncValue<UserId>, UserId, FutureOr<UserId>>
    with $FutureModifier<UserId>, $FutureProvider<UserId> {
  /// ログイン中のユーザーの ID
  ///
  /// ログイン中のユーザーはアプリ全体で使うので keepAlive にする
  CurrentUserIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentUserIdHash();

  @$internal
  @override
  $FutureProviderElement<UserId> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<UserId> create(Ref ref) {
    return currentUserId(ref);
  }
}

String _$currentUserIdHash() => r'894cefd765cb5c5a02464bd4d11af15fe7e5cb5e';
