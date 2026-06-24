import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/analyse/UI/view/report_view.dart';
import 'package:kutu_frontend/features/analyse/domain/entities/skin_analysis_result.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class SkinAnalysisReportPage extends StatelessWidget {
  final SkinAnalysisResult? analysisResult;
  final bool isFinishMode;

  const SkinAnalysisReportPage({
    super.key,
    this.analysisResult,
    this.isFinishMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountBloc, AccountState>(
      builder: (context, state) {
        final analysis = analysisResult ?? state.analysisResult;

        if (analysis == null) {
          return _buildErrorState(context);
        }
        return SkinAnalysisReportView(
          analysis: analysis,
          buttonLabel: isFinishMode
              ? S.of(context).finishButton
              : S.of(context).getCareButton,
          onGetCarePressed: isFinishMode
              ? () => context.go('/my-care')
              : () => context.goNamed('recommendations'),
        );
      },
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Scaffold(
      appBar: LayerAppBar(title: S.of(context).errorLabel),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 60,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              S.of(context).noAnalysisData,
              style: TextStyle(
                fontSize: 18,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 200,
              child: MainButton(
                text: S.of(context).goToHome,
                onPressed: () => context.goNamed('home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
