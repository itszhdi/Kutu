import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutu_frontend/core/DI/injection_container.dart';
import 'package:kutu_frontend/features/auth/UI/bloc/auth_bloc.dart';
import 'package:kutu_frontend/features/settings/data/datasources/help_remote_data_source.dart';
import 'package:kutu_frontend/features/settings/UI/views/help_view.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final userEmail =
            state is AuthAuthenticated ? state.user.email : '';
        return Scaffold(
          body: HelpView(
            userEmail: userEmail,
            onSendMessage: (category, email, message) async {
              await sl<HelpRemoteDataSource>().sendSupportMessage(
                category: category,
                message: message,
              );
            },
          ),
        );
      },
    );
  }
}
