part of 'subject.dart';

enum DifficultyLevel {
  beginner,
  intermediate,
  advanced,
  master,
  epic,
  unrated,
  unknown;

  factory DifficultyLevel.fromString(String str) {
    return switch (str) {
      "beginner"     || "b" => .beginner,
      "intermediate" || "i" => .intermediate,
      "advanced"     || "a" => .advanced,
      "master"       || "m" => .master,
      "epic"         || "e" => .epic,
      "unrated"      || "u" => .unrated,
      _                     => .unknown,
    };
  }

  @override
  toString() {
    return switch (this) {
      .beginner     => "beginner",
      .intermediate => "intermediate",
      .advanced     => "advanced",
      .master       => "master",
      .epic         => "epic",
      .unrated      => "unrated",
      .unknown      => "unknown",
    };
  }

  static List<DifficultyLevel> get orderedDifficulties => [
    .beginner,
    .intermediate,
    .advanced,
    .master,
    .epic,
    .unrated,
    .unknown,
  ];
}

enum SubjectCategoryFilter {
  level,
  name
  // TODO
  ;

  List<Subject> filterSubjects(List<Subject> subjectsList) {
    final list = <Subject>[];

    switch (this) {
      // filtering by level
      case .level:
        for (final level in DifficultyLevel.orderedDifficulties) {
          list.addAll(subjectsList.where((s) => s.level == level));
        }
        return list;

      // filtering by name
      case .name:
        // TODO: a better analyzer
        for (final c
            in 'a b c d e f g h i j k l m n o p q r s t u v w x y z'.split(
              '',
            )) {
          list.addAll(
            subjectsList.where((s) => s.name.toLowerCase().startsWith(c)),
          );
        }
        return list;

      case _:
        return [];
    }
  }
}
