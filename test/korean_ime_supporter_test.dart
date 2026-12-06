import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ime_input_kit/flutter_ime_input_kit.dart';

void main() {
  test('keeps active Korean IME composing text intact', () {
    final formatter=KoreanIMESupporter.formattersFor(KoreanImeInputPolicy.koreanEnglishOnly).single;
    const old=TextEditingValue(text: '');
    const composing=TextEditingValue(text:'ㅎ1', selection:TextSelection.collapsed(offset:2), composing:TextRange(start:0,end:2));
    expect(formatter.formatEditUpdate(old,composing), composing);
  });
  test('filters unsupported characters after composition', () {
    final formatter=KoreanIMESupporter.formattersFor(KoreanImeInputPolicy.koreanEnglishOnly).single;
    const incoming=TextEditingValue(text:'안녕123hello', selection:TextSelection.collapsed(offset:10));
    expect(formatter.formatEditUpdate(const TextEditingValue(),incoming).text, '안녕hello');
  });
}
