# Flutter IME Input Kit

[English](README.md) | [한국어](README.ko.md) | [Architecture](ARCHITECTURE.md) | [아키텍처](ARCHITECTURE.ko.md)

한글 IME 조합을 보존하는 입력 필터·정규화·디바운스 검색.

## 설치

현재 GitHub 소스 배포만 지원합니다. pub.dev에는 게시되지 않았습니다. pubspec.yaml에 다음 의존성을 추가하세요.

~~~yaml
dependencies:
  flutter_ime_input_kit:
    git:
      url: https://github.com/hoony5/boiled-flutter-input-kit.git
      ref: v0.2.1
~~~

flutter pub get

## 사용 예제

~~~dart
import 'package:flutter_ime_input_kit/flutter_ime_input_kit.dart';

Future<void> main() async {
  final controller = DebouncedQueryController(onQuery: print);
  controller.add('search');
  await Future<void>.delayed(const Duration(milliseconds: 250));
  controller.dispose();
}
~~~

## 구성과 책임

- AppInputPolicy: 순수 문자열 정규화·검증
- KoreanIMESupporter: Flutter 편집값 어댑터
- DebouncedQueryController: 정규화·중복 방지·검색 전달·폐기.

## 데이터 흐름

~~~text
편집값 → IME 대응 필터 → 확정 입력 → 정규화 → 검색 콜백
~~~

## 경계와 제약

IME 대응 허용 목록은 조합 중 입력을 보존한다. 서버 보안 검증을 대체하지 않으며 오류 문구는 한국어다. 비동기 요청 취소는 호스트 책임이다.

## 검증

~~~sh
flutter pub get
flutter analyze
flutter test
~~~

실행 결과가 확인되기 전에는 테스트 통과나 성능을 보장하지 않는다.

## 라이선스

[MIT](LICENSE) · BOILED (보일드) / hoony5. 제3자 권리 고지는 별도로 적용된다.
