part of 'learning_path.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  void showSubjectSearchContext(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(body: _SearchContextWidget()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        row.mainAxisAlignment(.spaceBetween)(
          children: [
            h1('Learn'),
            outlinedIconButton(
              Icon(Icons.search),
              onPress: () => showSubjectSearchContext(context),
            ),
          ],
        ),
      ],
    );
  }
}

class _SearchContextWidget extends SignalWidget {
  _SearchContextWidget();

  final subjectSearch = Search<Subject>();

  @override
  Widget build(BuildContext context) {
    // first we need to add all the subjects to the list
    subjectSearchResults.value = Subject.allSubjects;

    // then build
    return column(
      children: <Widget>[
        primaryButton(
          child: text('back'),
          onPress: () => Navigator.pop(context),
        ),
        TextField(
          onChanged: (txt) {
            // updates the userSearch signal
            userSearch.value = txt;

            // searches for subjects where the title has some match
            subjectSearchResults.value = subjectSearch.find(
              items: Subject.allSubjects,
              searchText: txt,
              characteristic: .title,
            );
          },
        ),
        column.crossAxisAlignment(.start)(
          children: <Widget>[
            text('results:'),
            ...subjectSearchResults.value.map<SubjectWidget>(
              (s) => .listItem(s),
            ),
          ],
        ),
      ],
    );
  }
}

class LearningPathWidget extends StatelessWidget {
  const LearningPathWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: outlinedBox.width(95.w).onDesktop(.width(70.w)).height(60.h)(
        child: InteractiveViewer(
          // allows child to be bigger than screen
          constrained: false,
          // margin for border
          boundaryMargin: .all(50),

          minScale: 0.6,
          maxScale: 1.1,

          child: Stack(),
        ),
      ),
    );
  }
}

class _SubjectComponentManager {
  /// A list containing all the subjects, separated by level
  Iterable<_SubjectComponent> get components sync* {
    final subjects = Subject.filterBy(.level);

    for (final s in subjects) {
      final subjectComponent = s.toSubjectComponent();
      _logger.d(
        'converted subject $s into a subject component $subjectComponent.',
      );
      yield subjectComponent;
    }
  }
}

final class _SubjectComponent {
  static final List<_SubjectComponent> allComponents = [];

  final Subject subject;
  late final Point position;
  List<Point>? arrowFrom;
  _SubjectComponent({
    required this.subject,
    //required this.position,
    //this.arrowFrom,
  }) {
    position = _nextPosition(subject);
    allComponents.add(this);
  }

  static Point _nextPosition(Subject subject) {
    final raddr = _ComponentRegionAddress.fromDifficultyLevel(subject.level),
        raddrNum = raddr.asNumber;

    if (allComponents.isEmpty) {
      // TODO: logic
      return Point(0, 0);
    } else {
      // TODO: another logic
      return Point(0, 0);
    }
  }
}

extension on Subject {
  _SubjectComponent toSubjectComponent() => .new(
    subject: this,
    //position: _SubjectComponent._nextPosition(this),
    //arrowFrom: [],
  );
}

enum _ComponentRegionAddress {
  addr0,
  addr1,
  addr2,
  addr3,
  addr4,
  addrX1,
  addrX2;

  factory fromDifficultyLevel(DifficultyLevel level) => switch (level) {
    .beginner => .addr0,
    .intermediate => .addr1,
    .advanced => .addr2,
    .master => .addr3,
    .epic => addr4,
    .unrated => addrX1,
    .unknown => addrX2,
  };

  int get asNumber => switch (this) {
    .addr0 => 0,
    .addr1 => 1,
    .addr2 => 2,
    .addr3 => 3,
    .addr4 => 4,
    // Both addrX1 and addrX2 are for two separated regions, where is also available for the user.
    // Components of these regions cannot be among the other components.
    .addrX1 => -1,
    .addrX2 => -2,
  };
}
