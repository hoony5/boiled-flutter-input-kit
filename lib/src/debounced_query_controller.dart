import 'dart:async';

typedef QueryNormalizer = String Function(String value);
typedef QueryListener = void Function(String query);

/// 검색/자동완성 입력의 공통 query lifecycle.
///
/// UI나 Riverpod에 의존하지 않는다. 빈 입력은 즉시 반영하고, 나머지는 debounce
/// 하며 같은 정규화 query는 중복 전달하지 않는다.
final class DebouncedQueryController {
  DebouncedQueryController({
    required this.onQuery,
    this.delay = const Duration(milliseconds: 180),
    QueryNormalizer? normalize,
  }) : normalize = normalize ?? _defaultNormalize;

  final QueryListener onQuery;
  final Duration delay;
  final QueryNormalizer normalize;

  Timer? _timer;
  String? _lastDispatched;
  bool _disposed = false;

  void add(String rawQuery) {
    if (_disposed) return;
    _timer?.cancel();
    final query = normalize(rawQuery);
    if (query.isEmpty) {
      _dispatch(query);
      return;
    }
    _timer = Timer(delay, () => _dispatch(query));
  }

  void flush(String rawQuery) {
    if (_disposed) return;
    _timer?.cancel();
    _dispatch(normalize(rawQuery));
  }

  void _dispatch(String query) {
    if (_disposed || query == _lastDispatched) return;
    _lastDispatched = query;
    onQuery(query);
  }

  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _timer = null;
  }

  static String _defaultNormalize(String value) => value.trim();
}
