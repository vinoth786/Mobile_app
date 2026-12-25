import 'package:freezed_annotation/freezed_annotation.dart';

part 'inbox_item.freezed.dart';

@freezed
abstract class InboxItem with _$InboxItem {
  const factory InboxItem({
    required String id,
    required String title,
    required String body,
    required DateTime createdAt,
    required bool isRead,
    String? link,
  }) = _InboxItem;
}
