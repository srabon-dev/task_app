

import 'package:appifylab/app_export.dart';

extension ContentAppExtension on BuildContext {

  double get screenHeight => MediaQuery.of(this).size.height;
  double get screenWidth => MediaQuery.of(this).size.width;
}