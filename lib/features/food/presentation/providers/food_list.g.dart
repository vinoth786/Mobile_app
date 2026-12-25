// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FoodList)
final foodListProvider = FoodListProvider._();

final class FoodListProvider
    extends $AsyncNotifierProvider<FoodList, PagedState<Experience>> {
  FoodListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodListHash();

  @$internal
  @override
  FoodList create() => FoodList();
}

String _$foodListHash() => r'774bc61551a32904a1180f42d2050bbe5532b436';

abstract class _$FoodList extends $AsyncNotifier<PagedState<Experience>> {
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
