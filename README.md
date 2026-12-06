# Flutter IME Input Kit

[English](README.md) | [한국어](README.ko.md) | [Architecture](ARCHITECTURE.md) | [아키텍처](ARCHITECTURE.ko.md)

Composition-aware input filtering, normalization and debounced queries.

## Installation

This release is distributed through GitHub only, not pub.dev. Add this dependency to your pubspec.yaml.

~~~yaml
dependencies:
  flutter_ime_input_kit:
    git:
      url: https://github.com/hoony5/boiled-flutter-input-kit.git
      ref: v0.2.1
~~~

flutter pub get

## Example

~~~dart
import 'package:flutter_ime_input_kit/flutter_ime_input_kit.dart';

Future<void> main() async {
  final controller = DebouncedQueryController(onQuery: print);
  controller.add('search');
  await Future<void>.delayed(const Duration(milliseconds: 250));
  controller.dispose();
}
~~~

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
