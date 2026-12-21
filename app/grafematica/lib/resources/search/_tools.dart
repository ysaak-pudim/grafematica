part of 'search.dart';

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

extension _ListFilterModelSearchTools on ListFilterModel {
  void applyWeights(String searchText) {
    for (final item in this) {
      item.applyWeight(searchText);
    }
  }

  void removeNullWeights() {
    removeWhere((i) => i.weight <= 0);
  }

  void orderByWeight() {
    if (isEmpty) return;

    final copyList = [...this];
    for (final i in range(0, length)) {
      this[i] = copyList.removeItemOfMaxWeight()!; // null check because the list is not empty here
    }
  }

  ListFilterComponent? removeItemOfMaxWeight() => isEmpty
      ? null
      : removeAt(
          indexOfMaxWeight!,
        ); // null check because the list is not empty here

  int? get indexOfMaxWeight {
    // must return null when list is empty
    if (isEmpty) return null;
    // a too simple case
    if (length == 1) return 0;

    // algorithm for 2 or more items
    int indexOfMaxWeight_ = 0;
    for (int i in range(0, length)) {
      if (this[i].weight > this[indexOfMaxWeight_].weight) {
        indexOfMaxWeight_ = i;
      }
    }

    return indexOfMaxWeight_;
  }

  List<Searchable> get simplified =>
      map<Searchable>((item) => item.searchable).toList();
}

extension _ListFilterComponentSearchTools on ListFilterComponent {
  void applyWeight(String searchText) {
    weight = getSearchWeight(searchText);
  }

  int getSearchWeight(String searchText) {
    final txt = filterItem.toString();
    // weight variable
    int weight = 0;

    // weight of most interest
    if (txt.startsWith(searchText)) {
      weight = 100;

      // otherwise another weight analysis
    } else {
      for (final word in searchText.split(' ')) {
        if (txt.contains(word)) {
          var wordTempWeight = 4;
          final int occurrencies = txt.split(word).length - 1;

          if (occurrencies >= 2) {
            wordTempWeight *= occurrencies;
          }

          weight += wordTempWeight;
        }
      }
    }

    final enableExprAlgorithm = weight == 0;

    if (enableExprAlgorithm) {
      // TODO
    }

    return weight;
  }
}
