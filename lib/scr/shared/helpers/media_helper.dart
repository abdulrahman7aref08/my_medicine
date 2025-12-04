import 'package:flutter/widgets.dart';

class MediaHelper {
  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static bool isTablet(BuildContext context) =>
      width(context) > 600;

  static bool isDesktop(BuildContext context) =>
      width(context) > 1100;
}