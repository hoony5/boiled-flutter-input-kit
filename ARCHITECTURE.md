# Flutter IME Input Kit Architecture

[English](README.md) | [한국어](README.ko.md) | [Architecture](ARCHITECTURE.md) | [아키텍처](ARCHITECTURE.ko.md)

Composition-aware input filtering, normalization and debounced queries.

## Design principles

BOILED libraries favor small reusable units, explicit contracts and boundaries, one-way dependencies, and host-owned state and effects. Libraries do not take ownership of host business rules or production infrastructure. Each responsibility is validated against source contracts and tests.

## Components and responsibilities

- AppInputPolicy: pure normalization and validation
- KoreanIMESupporter: Flutter TextEditingValue adapter
- DebouncedQueryController: normalized, deduplicated query dispatch and disposal.

## Data flow

~~~text
TextEditingValue → IME-aware formatter → committed text → normalization → query callback
~~~

## Boundaries and limitations

IME-aware allow-list preserves active composition. Input validation is not server security; Korean error strings remain. The host owns asynchronous request cancellation.

## Verification

~~~sh
flutter pub get
flutter analyze
flutter test
~~~

Passing status and performance claims require actual execution evidence.

## License

[MIT](LICENSE) · BOILED / hoony5. Third-party notices remain applicable.
