// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_mode_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Which side of the marketplace is shown. Host mode needs the host role, so
/// it ends on its own when the user signs out.

@ProviderFor(AppModeController)
final appModeControllerProvider = AppModeControllerProvider._();

/// Which side of the marketplace is shown. Host mode needs the host role, so
/// it ends on its own when the user signs out.
final class AppModeControllerProvider
    extends $NotifierProvider<AppModeController, AppMode> {
  /// Which side of the marketplace is shown. Host mode needs the host role, so
  /// it ends on its own when the user signs out.
  AppModeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appModeControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appModeControllerHash();

  @$internal
  @override
  AppModeController create() => AppModeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppMode>(value),
    );
  }
}

String _$appModeControllerHash() => r'6ff4724cefff94a906216dff8595048ce38d4963';

/// Which side of the marketplace is shown. Host mode needs the host role, so
/// it ends on its own when the user signs out.

abstract class _$AppModeController extends $Notifier<AppMode> {
  AppMode build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AppMode, AppMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppMode, AppMode>,
              AppMode,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
