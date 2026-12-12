import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:isar_community/isar.dart';

part 'ayarlar.g.dart';

@collection
class Settings {
  Id id = Isar.autoIncrement;

  // cyraenn: varsayılan tema koyu + turuncu (kullanıcı ayarlardan değiştirebilir)
  bool darkMode = true;
  String themeString = "FlexScheme.orangeM3";
  int goalSteps = 10000;
  
  @ignore
  FlexScheme get themeScheme => FlexScheme.values.firstWhere(
        (scheme) => scheme.toString() == themeString,
        orElse: () => FlexScheme.orangeM3,
      );

  @ignore
  FlexSchemeColor get schemeColor => darkMode
      ? FlexColor.schemes[themeScheme]!.dark
      : FlexColor.schemes[themeScheme]!.light;

  @ignore
  ThemeData get theme => darkMode
      ? FlexThemeData.dark(scheme: themeScheme)
      : FlexThemeData.light(scheme: themeScheme);
}
