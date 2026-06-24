import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/search/UI/views/filter_view.dart';
import 'package:kutu_frontend/features/search/UI/bloc/filter/filter_bloc.dart';
import 'package:kutu_frontend/features/search/data/models/filter_params_model.dart';

class FilterPage extends StatelessWidget {
  final FilterParamsModel? currentParams;

  const FilterPage({super.key, this.currentParams});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<FilterBloc>()..add(FilterLoadOptions()),
      child: FilterView(initialParams: currentParams),
    );
  }
}
