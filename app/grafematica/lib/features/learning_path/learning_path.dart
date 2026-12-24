import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:sizer/sizer.dart';

import 'package:grafematica/base/base.dart';
import 'package:grafematica/resources/subject/subject.dart';
import 'package:grafematica/resources/search/search.dart';
import 'package:grafematica/style/ui_components/ui_components.dart';

part 'data.dart';
part 'tools.dart';
part 'widgets.dart';

final _logger = Logger();

class LearningPathPage extends StatelessWidget {
  const LearningPathPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: column.crossAxisAlignment(.start)(
        children: [
          HeaderWidget(),
          Row(
            mainAxisSize: .max,
            //mainAxisAlignment: .spaceBetween,
            spacing: 2,
            children: [LearningPathWidget()],
          ),
        ],
      ),
    );
  }
}
