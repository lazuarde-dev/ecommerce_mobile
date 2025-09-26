// Place fonts/icomoon.ttf in your fonts/ directory and
// add the following to your pubspec.yaml
// flutter:
//   fonts:
//    - family: icomoon
//      fonts:
//       - asset: fonts/icomoon.ttf
import 'package:flutter/widgets.dart';

class Icomoon {
  Icomoon._(); //private constraction

  static const String _fontFamily = 'icomoon';

  static const IconData faShoppingBaske = IconData(0xe902, fontFamily: _fontFamily);
  static const IconData biSearch = IconData(0xe900, fontFamily: _fontFamily);
  static const IconData group4 = IconData(0xe901, fontFamily: _fontFamily);
  static const IconData rivetIconsFilter = IconData(0xe903, fontFamily: _fontFamily);
}
