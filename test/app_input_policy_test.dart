import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ime_input_kit/flutter_ime_input_kit.dart';

void main() {
  test('normalizes single line and multilines without app policy', () {
    expect(AppInputPolicy.normalizeSingleLine('  A  B \t C '), 'A B C');
    expect(AppInputPolicy.normalizeMultiline('  A\r\nB\rC  '), 'A\nB\nC');
  });
  test('validates identifiers, email and unsafe controls', () {
    expect(() => AppInputPolicy.validateIdentifier('id_123','ID'), returnsNormally);
    expect(() => AppInputPolicy.validateIdentifier('bad/id','ID'), throwsFormatException);
    expect(() => AppInputPolicy.validateEmail('abc@example.org'), returnsNormally);
    expect(() => AppInputPolicy.validateEmail('abc@'), throwsFormatException);
    expect(() => AppInputPolicy.validatePlainText('a\u202eb',fieldName:'text',maxLength:20), throwsFormatException);
  });
}
