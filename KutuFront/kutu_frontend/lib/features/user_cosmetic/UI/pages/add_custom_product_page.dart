import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kutu_frontend/features/user_cosmetic/UI/bloc/user_cosmetic_bloc.dart';
import 'package:kutu_frontend/features/user_cosmetic/UI/view/add_custom_product_view.dart';

class AddCustomProductPage extends StatelessWidget {
  final int? stepNumber;
  final String? categoryName;

  const AddCustomProductPage({super.key, this.stepNumber, this.categoryName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<UserCosmeticBloc>(),
      child: AddCustomProductView(
        stepNumber: stepNumber,
        categoryName: categoryName,
      ),
    );
  }
}
