import 'package:flutter/material.dart';

part 'colors.dart';

abstract class AppColorsSchema {
  MainColor get primaryColor => blue;

  Brightness get brightness;

  TextColors get textColors;

  ShapeColors get shapeColors;

  StatusColors get statusColors =>
      StatusColors(fail: Colors.red, success: Colors.green);

  MainColor white = MainColor(0xffffffff);
  Color grey = Colors.grey;
  MainColor blue = MainColor(Colors.blue.toARGB32());
}

class LightAppColorSchema extends AppColorsSchema {
  @override
  Brightness get brightness => Brightness.light;

  @override
  TextColors get textColors => TextColors();

  @override
  ShapeColors get shapeColors => throw UnimplementedError();
}

class DarkAppColorSchema extends AppColorsSchema {
  @override
  Brightness get brightness => Brightness.dark;

  @override
  ShapeColors get shapeColors => throw UnimplementedError();

  @override
  TextColors get textColors => TextColors();
}
