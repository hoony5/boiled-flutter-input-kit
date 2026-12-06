import 'package:flutter_ime_input_kit/flutter_ime_input_kit.dart';

Future<void> main() async {
  final controller = DebouncedQueryController(onQuery: print);
  controller.add('search');
  await Future<void>.delayed(const Duration(milliseconds: 250));
  controller.dispose();
}
