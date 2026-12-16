enum CharacteristicOfSearch {
  title,
  description,
  creationDate,
  modificationDate,
}

typedef ListFilterComponent<K> = (
  Searchable component, {
  K filterItem,
  double weight,
});
typedef ListFilterModel<K> = List<ListFilterComponent<K>>;

class Search {
  static ListFilterModel find<T extends Searchable>({
    required Iterable<T> items,
    required String searchText,
    required CharacteristicOfSearch characteristic,
  }) {
    try {
      switch (characteristic) {
        // .title case.
        // It uses a lightweight algorithm to find matches on titles
        // based on [searchText] variable
        case .title:
          final list = _stringFilter(
            items
                .map<ListFilterComponent<String>>(
                  (i) => (i, filterItem: i.title, weight: 0),
                )
                .toList(),
            searchText,
          );

        // .description case.
        // It uses the same algorithm as for the .title case.
        case .description:
          final list = _stringFilter(
            items
                .map<ListFilterComponent<String>>(
                  (i) => (i, filterItem: i.description, weight: 0),
                )
                .toList(),
            searchText,
          );

        // .creationDate case.
        // It uses a proper algorithm, based on .title case algorithm
        case .creationDate:
          final list = items
              .map<ListFilterComponent<DateTime>>(
                (i) => (i, filterItem: i.creationDate, weight: 0),
              )
              .toList();

        // .modificationDate case.
        // It uses the same algorithm as for the .creationDate case.
        case .modificationDate:
          final list = items
              .map<ListFilterComponent<DateTime>>(
                (i) => (i, filterItem: i.modificationDate, weight: 0),
              )
              .toList();

        // TODO
      }
    } catch (e) {
      //
    }
    return [];
  }

  static ListFilterModel<String> _stringFilter(
    ListFilterModel<String> list,
    String text,
  ) {
    // TODO
    return [];
  }
}

abstract class Searchable {
  late String title;
  late String description;
  late DateTime creationDate;
  late DateTime modificationDate;
}
