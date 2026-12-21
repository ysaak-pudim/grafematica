part of 'learn_page.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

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

void showSubjectSearchContext(BuildContext context) {
  // TODO
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (context) => Scaffold(body: SearchContextWidget()),
    ),
  );
}

class SearchContextWidget extends SignalWidget {
  const SearchContextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return column(
      children: <Widget>[
        primaryButton(
          child: text('back'),
          onPress: () => Navigator.pop(context),
        ),
        TextField(
          onChanged: (txt) {
            print('search changed: $txt');
            userSearch.value = txt;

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
              (r) => .listItem(subject: r),
            ),
          ],
        ),
      ],
    );
  }
}
