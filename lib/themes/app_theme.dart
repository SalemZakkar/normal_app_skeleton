import 'package:flutter/material.dart';

import 'app_colors_shema.dart';

class AppTheme {
  final AppColorsSchema _schema;

  AppTheme(this._schema);

  ThemeData getThemeData() => ThemeData();
}

extension ContextAppThemeExtension on BuildContext {
  AppColorsSchema get appColors {
    AppColorsSchema schema =
        MediaQuery.of(this).platformBrightness == Brightness.dark
        ? DarkAppColorSchema()
        : LightAppColorSchema();
    return schema;
  }

  ThemeData get theme => AppTheme(appColors).getThemeData();

  TextTheme get textTheme => Theme.of(this).textTheme;
}

extension ThemeUtils on ThemeData {
  AppColorsSchema get appColors {
    AppColorsSchema schema = brightness == Brightness.dark
        ? DarkAppColorSchema()
        : LightAppColorSchema();
    return schema;
  }
}

extension ColorUtil on Color {

}
