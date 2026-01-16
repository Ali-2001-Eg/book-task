import 'package:flutter/material.dart';
import '../../core/extensions/extensions.dart';

class AppColors {
  static Color get primary => const Color.fromRGBO(81, 82, 221, 1);
  static Color get secondary => HexColor.fromHex('#083740');

  static Color get color1 => HexColor.fromHex('112C71');
  static Color get color2 => HexColor.fromHex('#162B68');
  static Color get color3 => HexColor.fromHex('#42EADD');
  static Color get color4 => HexColor.fromHex('#5A5BE5');
  static Color get color5 => HexColor.fromHex('#AB5CFA');

  static Color get tealCustom => HexColor.fromHex('66DDE3');
  static Color get tealAccent => Colors.teal.withValues(alpha: 0.35);
  static Color get purpleAccent => Colors.purpleAccent.withValues(alpha: 0.25);

  static LinearGradient primaryGradient = LinearGradient(
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
    colors: [
      Colors.teal.withValues(alpha: 0.15),
      Colors.white,
      Colors.purpleAccent.withValues(alpha: 0.08),
      Colors.teal.withValues(alpha: 0.15),
    ],
    stops: const [0.0, 0.4, 0.7, 1.0],
  );
}
