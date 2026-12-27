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

          child: SizedBox(
            width: 10000,
            height: 5000,
            child: Stack(
              children: [
                for (final c in _SubjectComponentManager.components)
                  Positioned(
                    left: c.position.x.toDouble(),
                    top: c.position.y.toDouble(),
                    child: SubjectWidget.learningPath(c.subject),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SubjectComponentManager {
  static bool cached = false;

  /// A list containing all the subject components, separated by level
  static Iterable<_SubjectComponent> get components sync* {
    // Simple important step before
    if (cached) {
      for (final c in _SubjectComponent._allComponents) {
        yield c;
      }

      return;
    } else if (
    // TODO: it must verify if was added new subjects
    true) {
      // TODO: logic
    }

    // Now the algorithm

    final subjects = Subject.allSubjects;

    for (final s in subjects) {
      s.toSubjectComponent();
    }

    for (final disorderedRegion_
        in _SubjectComponent._allComponentsByRegion.values) {
      // ordered region
      final region = orderByDependencies(disorderedRegion_).toList();
      // avoids some troubles
      if (region.isEmpty) continue;

      for (var remaining = region.length, i = -1, dlvl = 0; ; remaining--) {
        if (remaining == 0) break;
        final component = region[region.length - remaining];
        if (component.dlvl_ == dlvl) {
          i++;
        } else {
          i = 0;
          dlvl = component.dlvl_;
        }
        component.position = Point(200 * i, 150 * dlvl);
        yield component;
      }
    }

    cached = true;
  }

  static Iterable<_SubjectComponent> orderByDependencies(
    Iterable<_SubjectComponent> region,
  ) sync* {
    int level = 0;
    Set<_SubjectComponent> cache = {};

    do {
      // INITIAL PART
      if (level == 0) {
        cache = region
            .where((component) => component.subject.dependencyLevel == 0)
            .toSet();

        for (final component in cache) {
          yield component;
        }

        level++;
      }

      // FORWARD PART
      // step 1
      cache = {
        for (final component in cache)
          ...component.subject.dependents
              .where((d) => d.dependencyLevel == level)
              .map((s) => s.component!),
      };

      // step 2
      for (final component in cache) {
        yield component;
      }

      level++;
    } while (cache.isNotEmpty);
  }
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

final class _SubjectComponent {
  static List<_SubjectComponent> _allComponents = [];
  static Map<_ComponentRegionAddress, List<_SubjectComponent>>
  _allComponentsByRegion = {
    for (final r in _ComponentRegionAddress.values) r: [],
  };

  final Subject subject;
  late Point position;
  List<Point>? arrowFrom;
  int get dlvl_ => subject.dependencyLevel;
  late final _ComponentRegionAddress _raddr;

  factory _SubjectComponent({required Subject subject}) {
    final c = _SubjectComponent.raw(
      subject: subject,
      //position: _nextPosition(subject),
      arrowFrom: null,
    ).._raddr = _ComponentRegionAddress.fromDifficultyLevel(subject.level);

    _allComponents.add(c);
    _allComponentsByRegion[c._raddr]!.add(c);

    return c;
  }

  _SubjectComponent.raw({
    required this.subject,
    //required this.position,
    required this.arrowFrom,
  });

  void translateAddr(
    _ComponentRegionAddress addr, {
    required (num, num) translation,
  }) {
    for (final c in _allComponentsByRegion[addr]!) {
      c.position += Point(translation.$1, translation.$2);
    }
  }

  static void reset() {
    _allComponents = [];
    _allComponentsByRegion = {
      for (final r in _ComponentRegionAddress.values) r: [],
    };
    _subjectToComponentMap = {};
  }
}

var _subjectToComponentMap = <Subject, _SubjectComponent>{};

extension on Subject {
  _SubjectComponent toSubjectComponent() {
    final component = _SubjectComponent(subject: this);
    _subjectToComponentMap[this] = component;
    return component;
  }

  _SubjectComponent? get component => _subjectToComponentMap[this];
}
