// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'experience_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ExperienceList)
final experienceListProvider = ExperienceListProvider._();

final class ExperienceListProvider
    extends $AsyncNotifierProvider<ExperienceList, PagedState<Experience>> {
  ExperienceListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'experienceListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$experienceListHash();

  @$internal
  @override
  ExperienceList create() => ExperienceList();
}

String _$experienceListHash() => r'f8c7840454c9d95de17b28ccb0b77396ec443ae4';

abstract class _$ExperienceList extends $AsyncNotifier<PagedState<Experience>> {
  FutureOr<PagedState<Experience>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<PagedState<Experience>>, PagedState<Experience>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedState<Experience>>,
                PagedState<Experience>
              >,
              AsyncValue<PagedState<Experience>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
