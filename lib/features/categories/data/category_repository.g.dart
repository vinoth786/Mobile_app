// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_repository.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CategoryDto _$CategoryDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CategoryDto', json, ($checkedConvert) {
      final val = _CategoryDto(
        id: $checkedConvert('id', (v) => v as String),
        label: $checkedConvert('label', (v) => v as String),
        propertyType: $checkedConvert('property_type', (v) => v as String?),
        animation: $checkedConvert('animation', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'propertyType': 'property_type'});

Map<String, dynamic> _$CategoryDtoToJson(_CategoryDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'property_type': instance.propertyType,
      'animation': instance.animation,
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Read-only list with no logic of its own, so this provider is the
/// repository; an interface and a use case would add nothing.

@ProviderFor(categories)
final categoriesProvider = CategoriesProvider._();

/// Read-only list with no logic of its own, so this provider is the
/// repository; an interface and a use case would add nothing.

final class CategoriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<StayCategory>>,
          List<StayCategory>,
          FutureOr<List<StayCategory>>
        >
    with
        $FutureModifier<List<StayCategory>>,
        $FutureProvider<List<StayCategory>> {
  /// Read-only list with no logic of its own, so this provider is the
  /// repository; an interface and a use case would add nothing.
  CategoriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<StayCategory>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<StayCategory>> create(Ref ref) {
    return categories(ref);
  }
}

String _$categoriesHash() => r'360debc0f269ed3c1168fa9116b72984837416d7';
