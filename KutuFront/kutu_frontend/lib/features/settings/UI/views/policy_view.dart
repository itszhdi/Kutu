import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import '../bloc/policy/policy_bloc.dart';

class PolicyView extends StatelessWidget {
  const PolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PolicyBloc, PolicyState>(
      builder: (context, state) {
        if (state is PolicyLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          );
        }

        if (state is PolicyError) {
          return Center(child: Text(S.of(context).searchError(state.message)));
        }

        if (state is PolicyLoaded) {
          return Markdown(
            data: state.policy.content,
            selectable: true,
            styleSheet: MarkdownStyleSheet(
              h1: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              h2: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              p: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.onSurface,
                height: 1.5,
              ),
              listBullet: TextStyle(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 16,
              ),
              strong: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              blockSpacing: 16.0,
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}
