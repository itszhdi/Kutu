import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/analyse/UI/widgets/estimate_state_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/analyse/UI/bloc/analyse_bloc.dart';

class PopupManager {
  static const String _lastRatingDateKey = 'last_skin_rating_date';

  // Проверяет, прошло ли 7 дней
  static Future<bool> shouldShowRating() async {
    final prefs = await SharedPreferences.getInstance();
    final lastDateStr = prefs.getString(_lastRatingDateKey);

    if (lastDateStr == null) return true;

    final lastDate = DateTime.parse(lastDateStr);
    final now = DateTime.now();
    return now.difference(lastDate).inDays >= 7;
  }
  // static Future<bool> shouldShowRating() async {
  //   return true; // Временно заставляем всегда возвращать true
  // }

  static Future<void> showSkinRatingPopup(BuildContext context) async {
    if (!context.mounted) return;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => BlocProvider(
        create: (context) => sl<AnalyseBloc>(),
        child: const SkinRatingPopup(),
      ),
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastRatingDateKey, DateTime.now().toIso8601String());
  }
}
