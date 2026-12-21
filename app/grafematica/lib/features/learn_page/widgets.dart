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

class SearchContextWidget extends StatelessWidget {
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
            userSearch.value = txt;

            searchResults.value = Search.find<Subject>(
              items: Subject.allSubjects,
              searchText: txt,
              characteristic: .title,
            ) as ListFilterModel<Subject, String>;
          },
        ),
        column.crossAxisAlignment(.start)(
          children: <Widget>[
            text('results:'),
            ...searchResults.value.map<SubjectWidget>(
              (r) => .listItem(subject: r.$1),
            ),
          ],
        ),
      ],
    );
  }
}
