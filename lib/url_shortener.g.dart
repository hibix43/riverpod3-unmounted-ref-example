// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'url_shortener.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(urlShortener)
final urlShortenerProvider = UrlShortenerProvider._();

final class UrlShortenerProvider
    extends
        $FunctionalProvider<
          FakeUrlShortener,
          FakeUrlShortener,
          FakeUrlShortener
        >
    with $Provider<FakeUrlShortener> {
  UrlShortenerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'urlShortenerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$urlShortenerHash();

  @$internal
  @override
  $ProviderElement<FakeUrlShortener> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FakeUrlShortener create(Ref ref) {
    return urlShortener(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FakeUrlShortener value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FakeUrlShortener>(value),
    );
  }
}

String _$urlShortenerHash() => r'a3af65b75e703c9b8dab2cf5e82b377bbe3368a3';
