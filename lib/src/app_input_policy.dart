abstract final class AppInputPolicy {
  static const int emailMaxLength = 254;
  static const int passwordMaxLength = 256;
  static const int displayNameMaxLength = 80;
  static const int identifierMaxLength = 128;

  static String normalizeSingleLine(String value) {
    return value.trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  static String normalizeMultiline(String value) {
    return value.replaceAll('\r\n', '\n').replaceAll('\r', '\n').trim();
  }

  static void validatePlainText(
    String value, {
    required String fieldName,
    required int maxLength,
    bool allowEmpty = false,
    bool allowLineBreaks = false,
  }) {
    final normalized = allowLineBreaks
        ? normalizeMultiline(value)
        : normalizeSingleLine(value);
    if (!allowEmpty && normalized.isEmpty) {
      throw FormatException('$fieldName을(를) 입력해 주세요.');
    }
    if (normalized.length > maxLength) {
      throw FormatException('$fieldName은(는) $maxLength자 이하여야 합니다.');
    }
    _rejectUnsafeCharacters(normalized, allowLineBreaks: allowLineBreaks);
  }

  static void validateEmail(String value) {
    final email = value.trim();
    validatePlainText(email, fieldName: '이메일', maxLength: emailMaxLength);
    final at = email.indexOf('@');
    if (at <= 0 ||
        at != email.lastIndexOf('@') ||
        at == email.length - 1 ||
        email.contains(RegExp(r'\s'))) {
      throw const FormatException('올바른 이메일 형식을 입력해 주세요.');
    }
  }

  static void validatePassword(String value, {int minLength = 4}) {
    if (value.length < minLength || value.length > passwordMaxLength) {
      throw FormatException('비밀번호는 $minLength~$passwordMaxLength자여야 합니다.');
    }
    _rejectUnsafeCharacters(value, allowLineBreaks: false);
  }

  static void validateIdentifier(String value, String fieldName) {
    if (value.isEmpty ||
        value.length > identifierMaxLength ||
        !RegExp(r'^[A-Za-z0-9._:-]+$').hasMatch(value)) {
      throw FormatException('$fieldName 형식이 올바르지 않습니다.');
    }
  }

  static void _rejectUnsafeCharacters(
    String value, {
    required bool allowLineBreaks,
  }) {
    for (final rune in value.runes) {
      final allowedWhitespace =
          allowLineBreaks && (rune == 0x09 || rune == 0x0a);
      final control = rune <= 0x1f || (rune >= 0x7f && rune <= 0x9f);
      final bidiControl =
          rune == 0x061c ||
          rune == 0x200e ||
          rune == 0x200f ||
          (rune >= 0x202a && rune <= 0x202e) ||
          (rune >= 0x2066 && rune <= 0x2069);
      if ((control && !allowedWhitespace) || bidiControl) {
        throw const FormatException('표시를 왜곡할 수 있는 제어문자는 입력할 수 없습니다.');
      }
    }
  }
}
