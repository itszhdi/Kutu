import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/features/home/UI/views/home_view.dart';
import 'package:kutu_frontend/features/product/UI/bloc/product_bloc.dart';
import 'package:kutu_frontend/features/product/domain/repositories/cosmetic_repository.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProductBloc(sl<CosmeticRepository>())..add(TopProductsFetched()),
      child: const HomeView(),
    );
  }
}
