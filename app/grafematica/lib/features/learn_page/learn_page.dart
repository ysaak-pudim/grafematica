import 'package:material_ui/material_ui.dart';
import 'package:signals_flutter/signals_flutter.dart';

import 'package:grafematica/resources/style/ui_components/ui_components.dart';
import 'package:grafematica/resources/subject/subject.dart';
import 'package:grafematica/resources/search/search.dart';

part 'data.dart';
part 'widgets.dart';

class LearnPage extends StatelessWidget {
  const LearnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: column.crossAxisAlignment(.start)(
        children: [
          HeaderWidget(),
          SubjectWidget.listItem(
            subject: .new(
              title: "Fermat's Little Theorem",
              level: .intermediate,
              dependencies: {
                .new(
                  title: "Inclusion-Exclusion Principle",
                  level: .intermediate,
                ),
                .new(title: "Wilson's Theorem", level: .unrated),
                .new(title: "Sum of products"),
                .new(title: "Sum of partial items"),
              },
            ),
          ),
        ],
      ),
    );
  }
}
