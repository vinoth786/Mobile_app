// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_upload_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PhotoUploadController)
final photoUploadControllerProvider = PhotoUploadControllerFamily._();

final class PhotoUploadControllerProvider
    extends $NotifierProvider<PhotoUploadController, List<PhotoUpload>> {
  PhotoUploadControllerProvider._({
    required PhotoUploadControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'photoUploadControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$photoUploadControllerHash();

  @override
  String toString() {
    return r'photoUploadControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PhotoUploadController create() => PhotoUploadController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<PhotoUpload> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<PhotoUpload>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PhotoUploadControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$photoUploadControllerHash() =>
    r'61b5a4ba7c4d373862322928d94e89af04eadf89';

final class PhotoUploadControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PhotoUploadController,
          List<PhotoUpload>,
          List<PhotoUpload>,
          List<PhotoUpload>,
          String
        > {
  PhotoUploadControllerFamily._()
    : super(
        retry: null,
        name: r'photoUploadControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PhotoUploadControllerProvider call(String propertyId) =>
      PhotoUploadControllerProvider._(argument: propertyId, from: this);

  @override
  String toString() => r'photoUploadControllerProvider';
}

abstract class _$PhotoUploadController extends $Notifier<List<PhotoUpload>> {
  late final _$args = ref.$arg as String;
  String get propertyId => _$args;

  List<PhotoUpload> build(String propertyId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<PhotoUpload>, List<PhotoUpload>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<PhotoUpload>, List<PhotoUpload>>,
              List<PhotoUpload>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
