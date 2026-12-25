/// Client-side checks that give fast feedback. The backend decides.
abstract final class CredentialRules {
  static const minPasswordLength = 10;

  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static bool isEmail(String value) => _email.hasMatch(value.trim());

  /// Length matters more than composition rules (NIST SP 800-63B).
  static bool isPassword(String value) => value.length >= minPasswordLength;
}
