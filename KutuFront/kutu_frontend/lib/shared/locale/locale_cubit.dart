import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale> {
  final SharedPreferences _prefs;
  static const _localeKey = 'app_locale';

  static const List<String> _supportedLanguages = ['ru', 'kk', 'en'];

  // кубит сразу с правильным языком
  LocaleCubit(this._prefs) : super(_determineInitialLocale(_prefs));

  static Locale _determineInitialLocale(SharedPreferences prefs) {
    final savedLanguageCode = prefs.getString(_localeKey);

    if (savedLanguageCode != null &&
        _supportedLanguages.contains(savedLanguageCode)) {
      return Locale(savedLanguageCode);
    }

    // если сохраненного языка нет, узнаем язык системы устройства
    final systemLanguageCode =
        ui.PlatformDispatcher.instance.locale.languageCode;

    if (_supportedLanguages.contains(systemLanguageCode)) {
      return Locale(systemLanguageCode);
    }

    return const Locale('ru');
  }

  Future<void> changeLocale(String languageCode) async {
    await _prefs.setString(_localeKey, languageCode);
    emit(Locale(languageCode));
  }
}
