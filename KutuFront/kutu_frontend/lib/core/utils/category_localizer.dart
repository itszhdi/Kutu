import 'package:flutter/material.dart';
import 'package:kutu_frontend/generated/l10n.dart';

String localizeCategory(BuildContext context, String raw) {
  final s = S.of(context);
  switch (raw.toLowerCase()) {
    case 'очищение':
      return s.categoryCleansing;
    case 'тонизирование':
      return s.categoryToning;
    case 'увлажнение':
      return s.categoryMoisturizing;
    case 'уход за кожей вокруг глаз':
      return s.categoryEyeCare;
    case 'питание':
      return s.categoryNourishing;
    case 'защита от солнца (spf)':
      return s.categorySunProtection;
    case 'дополнительный уход':
      return s.categoryAdditionalCare;
    default:
      return raw;
  }
}
