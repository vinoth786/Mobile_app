// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inbox.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InboxItemDto _$InboxItemDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_InboxItemDto', json, ($checkedConvert) {
      final val = _InboxItemDto(
        id: $checkedConvert('id', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        body: $checkedConvert('body', (v) => v as String),
        createdAt: $checkedConvert(
          'created_at',
          (v) => const UtcDateTimeConverter().fromJson(v as String),
        ),
        isRead: $checkedConvert('is_read', (v) => v as bool? ?? false),
        link: $checkedConvert('link', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'createdAt': 'created_at', 'isRead': 'is_read'});

Map<String, dynamic> _$InboxItemDtoToJson(_InboxItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'created_at': const UtcDateTimeConverter().toJson(instance.createdAt),
      'is_read': instance.isRead,
      'link': instance.link,
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Inbox)
final inboxProvider = InboxProvider._();

final class InboxProvider
    extends $AsyncNotifierProvider<Inbox, PagedState<InboxItem>> {
  InboxProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inboxProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inboxHash();

  @$internal
  @override
  Inbox create() => Inbox();
}

String _$inboxHash() => r'e89c6ec5718ee8c690a051c1b1f0e146b4e61683';

abstract class _$Inbox extends $AsyncNotifier<PagedState<InboxItem>> {
  FutureOr<PagedState<InboxItem>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<PagedState<InboxItem>>, PagedState<InboxItem>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PagedState<InboxItem>>,
                PagedState<InboxItem>
              >,
              AsyncValue<PagedState<InboxItem>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
