part of 'subject.dart';

enum SubjectCategoryFilter {
  level,
  name,
  // TODO
  ;
  List<Subject> filterSubjects(List<Subject> subjectsList)  {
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
        // TODO: a better iteration, using a complete idioms letters list
        for (final c in 'a b c d e f g h i j k l m n o p q r s t u v w x y z'.split('')) {
          list.addAll(subjectsList.where((s) => s.name.toLowerCase().startsWith(c)));
        }
        return list;
        
    }
  }
}

enum DifficultyLevel {
  beginner,
  intermediate,
  advanced,
  master,
  epic,
  unrated;

  static List<DifficultyLevel> get orderedDifficulties => [
    .beginner,
    .intermediate,
    .advanced,
    .master,
    .epic,
    .unrated,
  ];

  @override
  toString() {
    switch (this) {
      case .beginner:
        return "beginner";
      case .intermediate:
        return "intermediate";
      case .advanced:
        return "advanced";
      case .master:
        return "master";
      case .epic:
        return "epic";
      case .unrated:
        return "unrated";
    }
  }
}

