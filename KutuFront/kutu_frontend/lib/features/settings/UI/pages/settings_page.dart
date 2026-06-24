import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart' as di;
import 'package:kutu_frontend/features/product/UI/bloc/product_bloc.dart';
import 'package:kutu_frontend/features/settings/UI/bloc/statistics/statistic_bloc.dart';
import 'package:kutu_frontend/features/settings/UI/views/settings_view.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<StatisticsBloc>()),
        BlocProvider(create: (_) => di.sl<ProductBloc>()),
      ],
      child: const SettingsView(),
    );
  }
}
