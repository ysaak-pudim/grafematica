part of 'graph.dart';

class Point {
  final num x;
  final num y;

  const Point(this.x, this.y);

  factory inTheMiddleOfTwoPoints(Point a, Point b) =>
      Point((a.x + b.x) / 2, (a.y + b.y) / 2);
}
