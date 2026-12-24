part of 'search.dart';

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
      this[i] = copyList.popItemOfMaxWeight()!; // null check because the list is not empty here
    }
  }

  ListFilterComponent? popItemOfMaxWeight() => isEmpty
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
    for (final i in range(1, length)) {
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
    // important treatment on 'searchText' and 'txt' variables
    searchText = searchText.toLowerCase().trimLeft().trimRight();
    final txt = filterItem.toString().toLowerCase();

    // weight variable
    int weight = 0;

    // weight of most interest
    if (txt.startsWith(searchText)) {
      weight = 100;

      // otherwise another weight analysis
    } else {
      for (final word in searchText.ssplit(' ')) {
        if (txt.contains(word)) {
          var wordWeight = 4;
          final int quantityOfOccurrencies = txt.ssplit(word).length - 1;

          if (quantityOfOccurrencies >= 2) {
            wordWeight *= quantityOfOccurrencies;
          }

          weight += wordWeight;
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
