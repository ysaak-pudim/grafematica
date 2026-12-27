part of 'math_components.dart';

final _fibonnaciCache = {1: 1, 2: 1};
int fibonnacci(int n) {
  if (_fibonnaciCache.keys.contains(n)) {
    return _fibonnaciCache[n]!;
  } else {
    final result = fibonnacci(n - 1) + fibonnacci(n - 2);
    _fibonnaciCache[n] = result;
    return result;
  }
}
