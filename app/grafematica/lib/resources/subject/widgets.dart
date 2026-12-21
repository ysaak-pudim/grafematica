part of 'subject.dart';

class SubjectWidget extends StatelessWidget {
  final Subject _subject;
  late final Widget _widget;

  SubjectWidget.listItem({super.key, required this._subject}) {
    _widget = LayoutBuilder(
      builder: (context, constraints) =>
          outlinedColumn.crossAxisAlignment(.start)(
            children: <Widget>[
              subjectTitleWidget(),
              Row(
                mainAxisAlignment: .spaceBetween,
                mainAxisSize: .max,
                children: [subjectLevelWidget(), subjectDependenciesWidget()],
              ),
            ],
          ),
    );
  }

  SubjectWidget.richGraphNode({super.key, required this._subject}) {
    //
  }

  SubjectWidget.graphNode({super.key, required this._subject}) {
    _widget = Pressable(child: levelCircleWidget(levelColor), onPress: () {});
  }

  SubjectWidget.mention({super.key, required this._subject}) {
    //TODO
  }

  String get levelName => _subject.level.toString();
  Color get levelColor => colorByLevel(_subject.level);

  Widget levelCircleWidget(Color color) => LayoutBuilder(
    builder: (context, _) => CircleAvatar(
      // simulate an outline around the colored circle
      backgroundColor: Theme.of(context).dividerColor,
      radius: 5,

      // colored circle to indicate the subject level
      child: CircleAvatar(backgroundColor: color, radius: 4),
    ),
  );

  Widget subjectTitleWidget() => box(child: h3(_subject.title));

  Widget subjectLevelWidget() =>
      outlinedRow
          .padding(.vertical(3).horizontal(5))
          .mainAxisSize(.min)
          .crossAxisAlignment(.center)(
        children: <Widget>[
          levelCircleWidget(levelColor),
          greyText.fontSize(12.5)(levelName),
        ],
      );

  Widget subjectDependenciesWidget() {
    return outlinedRow.padding(.all(5)).mainAxisSize(.min)(
      children: <Widget>[
        for (final pair in _subject.orderedDependenciesList)
          Row(
            children: [
              levelCircleWidget(colorByLevel(pair.level)),
              greyText.fontSize(10)(' ${pair.subjects.length}'),
            ],
          ),
      ],
    );
  }

  Widget subjectDependentsWidget() {
    return outlinedRow.padding(.all(5)).mainAxisSize(.min)(
      children: <Widget>[
        for (final pair in _subject.orderedDependentsList)
          Row(
            children: [
              levelCircleWidget(colorByLevel(pair.level)),
              greyText.fontSize(10)(' ${pair.subjects.length}'),
            ],
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    try {
      return _widget;
    } catch (e) {
      return box(child: Text(e.toString()));
    }
  }

  static Color colorByLevel(DifficultyLevel level) => switch (level) {
    .beginner => Colors.green,
    .intermediate => Colors.blue,
    .advanced => Colors.deepOrange,
    .master => Colors.black,
    .epic => Colors.deepPurple,
    .unrated => Colors.grey.withAlpha(130),
    .unknown => Colors.white30,
  };
}

void showSubjectPage(BuildContext context, Subject subject) {}
