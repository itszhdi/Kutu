import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/settings/UI/views/language_view.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';

class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLocaleCode = context.watch<LocaleCubit>().state.languageCode;

    return LanguageView(
      currentLocaleCode: currentLocaleCode,
      onLanguageSelected: (String code) {
        context.read<LocaleCubit>().changeLocale(code);
      },
    );
  }
}
