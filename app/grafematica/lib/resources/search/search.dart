part '_tools.dart';

enum CharacteristicOfSearch {
  title,
  description,
  creationDate,
  modificationDate,
}

abstract class Searchable {
  late String title;
  late String description;
  late DateTime creationDate;
  late DateTime modificationDate;
}

typedef ListFilterModel<S extends Searchable, K> =
    List<ListFilterComponent<S, K>>;

final class ListFilterComponent<S extends Searchable, K> {
  S searchable;
  K filterItem;
  int weight;

  ListFilterComponent(
    this.searchable, {
    required this.filterItem,
    this.weight = 0,
  });
}

final class Search<S extends Searchable> {
  List<S> find({
    required Iterable<S> items,
    required String searchText,
    required CharacteristicOfSearch characteristic,
  }) {
    try {
      switch (characteristic) {
        // .title case.
        // It uses a lightweight algorithm to find matches on titles
        // based on [searchText] variable
        case .title:
          return _stringFilter(
            items
                .map<ListFilterComponent<S, String>>(
                  (c) => .new(c, filterItem: c.title),
                )
                .toList(),
            searchText,
          );

        // .description case.
        // It uses the same algorithm as for the .title case.
        case .description:
          return _stringFilter(
            items
                .map<ListFilterComponent<S, String>>(
                  (c) => .new(c, filterItem: c.description),
                )
                .toList(),
            searchText,
          );

        // .creationDate case.
        // It uses a proper algorithm, based on .title case algorithm
        case .creationDate:
          return [];

        // .modificationDate case.
        // It uses the same algorithm as for the .creationDate case.
        case .modificationDate:
          return [];
        // TODO
      }
    } catch (e) {
      //
    }
    return [];
  }

  List<S> _stringFilter(ListFilterModel<S, String> items, String searchText) {
    items
      ..applyWeights(searchText)
      ..removeNullWeights()
      ..orderByWeight();

    return items.simplified as List<S>;
  }
}
