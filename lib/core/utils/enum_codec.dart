/// Reads an enum sent as `snake_case`. Unknown values map to [fallback], so a
/// value added on the backend does not break released app versions.
T enumFromApi<T extends Enum>(List<T> values, String? raw, T fallback) =>
    values.asNameMap()[_camel(raw ?? '')] ?? fallback;

T? enumFromApiOrNull<T extends Enum>(List<T> values, String? raw) =>
    values.asNameMap()[_camel(raw ?? '')];

String enumToApi(Enum value) => value.name.replaceAllMapped(
  RegExp('[A-Z]'),
  (match) => '_${match[0]!.toLowerCase()}',
);

String _camel(String raw) => raw.replaceAllMapped(
  RegExp('_([a-z])'),
  (match) => match[1]!.toUpperCase(),
);
