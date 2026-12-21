part of 'search.dart';

extension on String {
  List<String> pythonSplit(String pattern) {
    if (contains(pattern)) {
      return split(pattern);
    } else {
      return [this];
    }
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

  List<S> simplified<S extends Searchable>() =>
      map<S>((item) => item.searchable as S).toList();
}

extension _ListFilterComponentSearchTools on ListFilterComponent {
  void applyWeight(String searchText) {
    weight = getSearchWeight(searchText);
  }

  int getSearchWeight(String searchText) {
    searchText = searchText.trim().toLowerCase();
    final txt = filterItem.toString().toLowerCase();
    // weight variable
    int weight = 0;

    // weight of most interest
    if (txt.startsWith(searchText)) {
      weight = 100;

      // otherwise another weight analysis
    } else {
      for (final word in searchText.pythonSplit(' ')) {
        if (txt.contains(word)) {
          var wordTempWeight = 4;
          final int occurrencies = txt.pythonSplit(word).length - 1;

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
