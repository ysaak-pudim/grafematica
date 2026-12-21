part 'base.dart';

Iterable<int> range(int start, int stop, [int? step]) {
  if (step == 0) {
    throw ArgumentError.value(step, 'step', 'step should not be zero.');
  }
  final needsToDecrease = (stop - start).isNegative;
  final needsToIncrease = !needsToDecrease;
  final bool cannotReachFinal = step == null
      ? false
      : (needsToIncrease && step < 0 || needsToDecrease && step > 0);

  if (cannotReachFinal) {
    return [];
  } else {
    final step_ = step ?? (needsToIncrease ? 1 : -1);
    final count = ((stop - start) / step_).ceil();
    return .generate(count, (index) => start + (step_ * index));
  }
}
