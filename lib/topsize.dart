// lib/topsize.dart
import 'package:flutter/widgets.dart';

final topSizeTool = TopSize();

class TopSize {
  double getWidth(BuildContext context) =>
      View.of(context).physicalSize.width / View.of(context).devicePixelRatio;

  double getHeight(BuildContext context) =>
      View.of(context).physicalSize.height / View.of(context).devicePixelRatio;
}
