import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/account/UI/widgets/account_background.dart';
import 'package:kutu_frontend/features/analyse/UI/bloc/analyse_bloc.dart';
import 'package:kutu_frontend/features/analyse/UI/view/allergies_comment_view.dart';

class CommentPage extends StatelessWidget {
  const CommentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => sl<AnalyseBloc>(),
        child: Stack(
          children: [
            const AccountBackground(),
            BlocListener<AnalyseBloc, AnalyseState>(
              listener: (context, state) {
                if (state is AnalyseSuccess) {
                  context.pushNamed('analyse-scan');
                } else if (state is AnalyseFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              child: const AllergiesCommentView(),
            ),
          ],
        ),
      ),
    );
  }
}
