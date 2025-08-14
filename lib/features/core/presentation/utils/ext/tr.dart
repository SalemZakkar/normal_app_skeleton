import 'package:flutter/material.dart';
import 'package:sports_booking/generated/translation/translations.dart';

extension Translation on BuildContext {
  Translations get translation => Translations.of(this)!;
}
