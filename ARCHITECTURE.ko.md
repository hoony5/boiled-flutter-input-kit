# Flutter IME Input Kit 아키텍처

[English](README.md) | [한국어](README.ko.md) | [Architecture](ARCHITECTURE.md) | [아키텍처](ARCHITECTURE.ko.md)

한글 IME 조합을 보존하는 입력 필터·정규화·디바운스 검색.

## 설계 원칙

작고 독립적인 재사용 단위, 명시적인 계약과 경계, 단방향 의존성, 호스트 소유의 상태 및 부작용을 우선한다. 라이브러리는 호스트의 도메인 규칙이나 운영 인프라를 대신 소유하지 않는다. 각 책임은 실제 코드의 계약과 테스트로 확인한다.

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
