import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/settings/UI/bloc/policy/policy_bloc.dart';
import 'package:kutu_frontend/features/settings/UI/views/policy_view.dart';
import 'package:kutu_frontend/features/settings/domain/repositories/policy_repository.dart';
import 'package:kutu_frontend/shared/locale/locale_cubit.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';

class PolicyPage extends StatelessWidget {
  final String langCode;
  final String title;

  const PolicyPage({super.key, required this.langCode, required this.title});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PolicyBloc(GetIt.I<IPolicyRepository>())..add(LoadPolicy(langCode)),
      child: BlocListener<LocaleCubit, Locale>(
        listenWhen: (prev, next) => prev.languageCode != next.languageCode,
        listener: (ctx, locale) =>
            ctx.read<PolicyBloc>().add(LoadPolicy(locale.languageCode)),
        child: Scaffold(
          appBar: LayerAppBar(title: title, onBackPressed: () => context.pop()),
          body: const PolicyView(),
        ),
      ),
    );
  }
}
