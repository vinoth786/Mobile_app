const _mask = '***';

final _sensitiveKey = RegExp(
  'authorization|token|password|secret|cookie|signature|otp|card|cvv|email|phone',
  caseSensitive: false,
);
final _bearer = RegExp(r'Bearer\s+[\w\-.~+/=]+', caseSensitive: false);
final _jwt = RegExp(r'eyJ[\w-]+\.[\w-]+\.[\w-]*');

/// Masks values stored under sensitive keys, at any depth.
Map<String, Object?> redact(Map<String, Object?> input) => {
  for (final MapEntry(:key, :value) in input.entries)
    key: _sensitiveKey.hasMatch(key) ? _mask : _redactValue(value),
};

/// Masks credentials that appear inside free text.
String redactText(String input) =>
    input.replaceAll(_bearer, 'Bearer $_mask').replaceAll(_jwt, _mask);

Object? _redactValue(Object? value) => switch (value) {
  final Map<dynamic, dynamic> map => redact({
    for (final entry in map.entries) '${entry.key}': entry.value,
  }),
  final Iterable<dynamic> list => [for (final item in list) _redactValue(item)],
  final String text => redactText(text),
  _ => value,
};
