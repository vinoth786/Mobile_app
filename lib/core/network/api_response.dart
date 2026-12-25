/// JSON object as decoded by Dio.
typedef Json = Map<String, dynamic>;

/// One page of a cursor-paginated collection.
class Paged<T> {
  const Paged({required this.items, this.nextCursor});

  final List<T> items;
  final String? nextCursor;

  Paged<R> map<R>(R Function(T item) convert) =>
      Paged(items: items.map(convert).toList(), nextCursor: nextCursor);
}

/// Decoders for the backend envelope:
/// `{"data": ..., "meta": {"next_cursor": "..."}}`.
abstract final class ApiResponse {
  static T object<T>(Object? body, T Function(Json json) decode) =>
      decode(_data(body) as Json);

  static List<T> list<T>(Object? body, T Function(Json json) decode) => [
    for (final item in _data(body)! as List) decode(item as Json),
  ];

  static Paged<T> page<T>(Object? body, T Function(Json json) decode) {
    final meta = (body! as Json)['meta'];
    return Paged(
      items: list(body, decode),
      nextCursor: meta is Map ? meta['next_cursor'] as String? : null,
    );
  }

  static Object? _data(Object? body) => (body! as Json)['data'];
}
