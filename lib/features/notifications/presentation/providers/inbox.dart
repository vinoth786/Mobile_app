import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/logging/app_logger.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/features/notifications/domain/entities/inbox_item.dart';
import 'package:travluv/shared/models/paged_state.dart';

part 'inbox.freezed.dart';
part 'inbox.g.dart';

@freezed
abstract class InboxItemDto with _$InboxItemDto {
  const factory InboxItemDto({
    required String id,
    required String title,
    required String body,
    @UtcDateTimeConverter() required DateTime createdAt,
    @Default(false) bool isRead,
    String? link,
  }) = _InboxItemDto;
  const InboxItemDto._();

  factory InboxItemDto.fromJson(Map<String, dynamic> json) =>
      _$InboxItemDtoFromJson(json);

  InboxItem toEntity() => InboxItem(
    id: id,
    title: title,
    body: body,
    createdAt: createdAt,
    isRead: isRead,
    link: link,
  );
}

@riverpod
class Inbox extends _$Inbox with PaginationMixin<InboxItem> {
  @override
  Future<PagedState<InboxItem>> build() => loadFirst();

  @override
  Future<Paged<InboxItem>> fetchPage(String? cursor) async {
    final page = await ref
        .read(apiClientProvider)
        .getPage(
          ApiEndpoints.notifications,
          InboxItemDto.fromJson,
          query: {'cursor': cursor, 'limit': AppConstants.pageSize},
          cancelToken: ref.cancelToken(),
        );
    return page.map((item) => item.toEntity());
  }

  Future<void> markRead(InboxItem item) async {
    final current = state.value;
    if (item.isRead || current == null) return;
    state = AsyncData(
      current.copyWith(
        items: [
          for (final other in current.items)
            other.id == item.id ? other.copyWith(isRead: true) : other,
        ],
      ),
    );
    final logger = ref.read(appLoggerProvider);
    try {
      await ref
          .read(apiClientProvider)
          .command('PUT', ApiEndpoints.notificationRead(item.id));
    } on AppFailure catch (error) {
      // Only a badge depends on it; the next refresh shows the real state.
      logger.info('inbox.mark_read_failed', {'type': '${error.runtimeType}'});
    }
  }
}
