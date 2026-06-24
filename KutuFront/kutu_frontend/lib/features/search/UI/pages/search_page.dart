import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/search/UI/views/search_view.dart';
import 'package:kutu_frontend/features/search/UI/bloc/search/search_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart' as di;

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<SearchBloc>()..add(SearchInitialized()),
      child: const SearchView(),
    );
  }
}
