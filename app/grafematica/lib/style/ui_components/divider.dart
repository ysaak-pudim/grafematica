part of 'ui_components.dart';

final divider = BoxStyler()
    .width(1.5)
    .height(30)
    .onBuilder(
      (context) => .color(
        Theme.of(context).dividerColor
            .lerpWith(Theme.of(context).scaffoldBackgroundColor, 0.3),
      ),
    )();
