// Package imports:
import 'package:characters/characters.dart';

// Flutter imports:
import 'package:flutter/services.dart';

enum KoreanImeInputPolicy {
  none,
  generalText,
  koreanEnglishOnly,
  digitsOnly,
  decimalNumber,
  safeTextArea,
}

class KoreanIMESupporter {
  const KoreanIMESupporter._();

  static final RegExp _generalTextRegex = RegExp(
    // 일반 텍스트 입력에서 허용할 기본 문자 집합입니다.
    // 한글/영문뿐 아니라 숫자와 자주 쓰는 문장부호를 포함합니다.
    // 인증번호, 휴대폰번호처럼 더 강한 제한이 필요한 입력은
    // 각 필드의 inputFormatters에서 숫자 전용 formatter를 추가로 적용합니다.
    r'''[A-Za-z0-9ㄱ-ㅎㅏ-ㅣ가-힣ㆍ·\s.,!?…~\-_/()\[\]{}:;@#%&+=*"']''',
    unicode: true,
  );

  static final RegExp _koreanEnglishOnlyRegex = RegExp(
    r'[A-Za-zㄱ-ㅎㅏ-ㅣ가-힣]',
    unicode: true,
  );

  static final RegExp _decimalNumberRegex = RegExp(r'[0-9.]', unicode: true);

  static final RegExp _safeTextAreaRegex = RegExp(
    r"""[A-Za-z0-9ㄱ-ㅎㅏ-ㅣ가-힣ㆍ·\s.,!?…~\-_/()"']""",
    unicode: true,
  );

  static final RegExp _unsafeControlCharacters = RegExp(
    // 보이지 않는 제어 문자만 제거합니다.
    // - \x00-\x08: NULL, Backspace 등 일반 텍스트 입력에 필요 없는 제어 문자
    // - \x0B: Vertical Tab
    // - \x0C: Form Feed
    // - \x0E-\x1F: 기타 ASCII 제어 문자
    // - \x7F: Delete 제어 문자
    //
    // 의도적으로 \x09(Tab), \x0A(Line Feed), \x0D(Carriage Return)는 제외합니다.
    // 텍스트에어리어에서 탭/줄바꿈 입력은 허용할 수 있기 때문입니다.
    r'[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]',
  );

  static List<TextInputFormatter> defaultFormatters() {
    return formattersFor(KoreanImeInputPolicy.generalText);
  }

  static List<TextInputFormatter> formattersFor(KoreanImeInputPolicy policy) {
    return switch (policy) {
      KoreanImeInputPolicy.none => const <TextInputFormatter>[],
      KoreanImeInputPolicy.generalText => <TextInputFormatter>[
        _ImeAwareAllowFormatter(_generalTextRegex),
        FilteringTextInputFormatter.deny(_unsafeControlCharacters),
      ],
      KoreanImeInputPolicy.koreanEnglishOnly => <TextInputFormatter>[
        _ImeAwareAllowFormatter(_koreanEnglishOnlyRegex),
      ],
      KoreanImeInputPolicy.digitsOnly => <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
      ],
      KoreanImeInputPolicy.decimalNumber => <TextInputFormatter>[
        _ImeAwareAllowFormatter(_decimalNumberRegex),
      ],
      KoreanImeInputPolicy.safeTextArea => <TextInputFormatter>[
        _ImeAwareAllowFormatter(_safeTextAreaRegex),
        FilteringTextInputFormatter.deny(_unsafeControlCharacters),
      ],
    };
  }
}

class _ImeAwareAllowFormatter extends TextInputFormatter {
  const _ImeAwareAllowFormatter(this.allowPattern);

  final RegExp allowPattern;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // 한글 IME 조합 중에는 입력값을 변경하지 않습니다.
    // 조합 중 allow-list를 적용하면 초성/중성/종성이 잘려
    // 한글 입력이 끊기거나 누락될 수 있습니다.
    if (newValue.composing.isValid && !newValue.composing.isCollapsed) {
      return newValue;
    }

    final filteredText = newValue.text.characters
        .where((character) => allowPattern.hasMatch(character))
        .join();

    if (filteredText == newValue.text) {
      return newValue;
    }

    final selectionOffset = newValue.selection.end.clamp(
      0,
      filteredText.length,
    );

    return TextEditingValue(
      text: filteredText,
      selection: TextSelection.collapsed(offset: selectionOffset),
      composing: TextRange.empty,
    );
  }
}
