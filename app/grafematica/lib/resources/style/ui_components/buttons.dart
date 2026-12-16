part of 'ui_components.dart';

// primary
Widget primaryButton({required Widget child, VoidCallback? onPress}) =>
    PressableBox(style: primaryButtonStyle, onPress: onPress, child: child);

// secondary
Widget secondaryButton({required Widget child, VoidCallback? onPress}) =>
    PressableBox(style: buttonBaseStyle, onPress: onPress, child: child);

// outlined
Widget outlinedButton({required Widget child, VoidCallback? onPress}) =>
    PressableBox(style: outlinedButtonStyle, onPress: onPress, child: child);

// icon
Widget iconButton(Icon icon, {VoidCallback? onPress}) =>
    PressableBox(style: primaryButtonStyle, onPress: onPress, child: icon);

// outlined icon
Widget outlinedIconButton(Icon icon, {VoidCallback? onPress}) =>
    PressableBox(style: outlinedButtonStyle, onPress: onPress, child: icon);

//===================================

// STYLE PART

// primary button style
BoxStyler get primaryButtonStyle => buttonBaseStyle.onBuilder(
  (context) => BoxStyler().onHovered(.color(Theme.of(context).hoverColor)),
);

// outlined button style
BoxStyler get outlinedButtonStyle => buttonBaseStyle
    .merge(outlinedBoxBaseStyle)
    .onBuilder(
      ((context) => BoxStyler().onHovered(
        .border(.color(Theme.of(context).dividerColor.withAlpha(150))),
      )),
    );
