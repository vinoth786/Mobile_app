// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadTicket _$UploadTicketFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_UploadTicket', json, ($checkedConvert) {
      final val = _UploadTicket(
        uploadId: $checkedConvert('upload_id', (v) => v as String),
        url: $checkedConvert('url', (v) => v as String),
        headers: $checkedConvert(
          'headers',
          (v) =>
              (v as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k, e as String),
              ) ??
              const <String, String>{},
        ),
        fields: $checkedConvert(
          'fields',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ),
        ),
      );
      return val;
    }, fieldKeyMap: const {'uploadId': 'upload_id'});

Map<String, dynamic> _$UploadTicketToJson(_UploadTicket instance) =>
    <String, dynamic>{
      'upload_id': instance.uploadId,
      'url': instance.url,
      'headers': instance.headers,
      'fields': instance.fields,
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(uploadService)
final uploadServiceProvider = UploadServiceProvider._();

final class UploadServiceProvider
    extends $FunctionalProvider<UploadService, UploadService, UploadService>
    with $Provider<UploadService> {
  UploadServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uploadServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uploadServiceHash();

  @$internal
  @override
  $ProviderElement<UploadService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UploadService create(Ref ref) {
    return uploadService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UploadService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UploadService>(value),
    );
  }
}

String _$uploadServiceHash() => r'fb7e5f654560e12cc90c25db7978aef09bb9a73c';
