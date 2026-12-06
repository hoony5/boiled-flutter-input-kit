import 'package:flutter_ime_input_kit/flutter_ime_input_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('빈 query는 즉시 반영하고 입력 query는 debounce한다', () async {
    final queries = <String>[];
    final controller = DebouncedQueryController(
      delay: const Duration(milliseconds: 20),
      onQuery: queries.add,
    );
    addTearDown(controller.dispose);

    controller.add('  hello  ');
    expect(queries, isEmpty);
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(queries, <String>['hello']);

    controller.add('');
    expect(queries, <String>['hello', '']);
  });

  test('새 입력은 이전 debounce를 취소하고 동일 query는 중복 전달하지 않는다', () async {
    final queries = <String>[];
    final controller = DebouncedQueryController(
      delay: const Duration(milliseconds: 20),
      onQuery: queries.add,
    );
    addTearDown(controller.dispose);

    controller
      ..add('a')
      ..add('ab');
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(queries, <String>['ab']);

    controller.add(' ab ');
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(queries, <String>['ab']);
  });
}
