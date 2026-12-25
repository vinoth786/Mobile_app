import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, String> _messages(String language) {
  final file = File('lib/app/localization/arb/app_$language.arb');
  final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  return {
    for (final MapEntry(:key, :value) in json.entries)
      if (!key.startsWith('@')) key: value as String,
  };
}

Set<String> _placeholders(String message) => {
  for (final match in RegExp(r'\{(\w+)').allMatches(message)) match[1]!,
};

void main() {
  final english = _messages('en');

  for (final language in ['ta', 'hi', 'kn', 'ml', 'te']) {
    test('$language has every message with the same placeholders', () {
      final translated = _messages(language);
      expect(translated.keys.toSet(), english.keys.toSet());
      for (final MapEntry(:key, :value) in english.entries) {
        final arguments = _placeholders(value)
          ..removeWhere(
            (name) => !value.contains('{$name}') && !value.contains('{$name,'),
          );
        for (final argument in arguments) {
          expect(translated[key], contains('{$argument'), reason: key);
        }
      }
    });
  }
}
