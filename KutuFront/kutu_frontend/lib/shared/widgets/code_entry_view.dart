import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/custom_text_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';

class CodeEntryView extends StatefulWidget {
  final String title;
  final String labelText;
  final String buttonText;
  final String hintText;
  final Function(String code) onButtonPressed;
  final VoidCallback? onBackPressed;
  final String? backRoute;
  final bool showResendButton;
  final VoidCallback? onResendPressed;

  const CodeEntryView({
    super.key,
    required this.title,
    required this.buttonText,
    required this.onButtonPressed,
    this.labelText = 'Код',
    required this.hintText,
    this.onBackPressed,
    this.backRoute,
    this.showResendButton = false,
    this.onResendPressed,
  });

  @override
  State<CodeEntryView> createState() => _CodeEntryViewState();
}

class _CodeEntryViewState extends State<CodeEntryView> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _handlePress() {
    if (_formKey.currentState!.validate()) {
      widget.onButtonPressed(_codeController.text.trim());
    }
  }

  void _handleBackPress() {
    if (widget.onBackPressed != null) {
      widget.onBackPressed!();
      return;
    }

    if (widget.backRoute != null) {
      context.goNamed(widget.backRoute!);
      return;
    }

    context.pop();
  }

  void _handleResendPress() {
    if (widget.onResendPressed != null) {
      widget.onResendPressed!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 150, bottom: 20),
            child: FrostedGlassCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 55.0,
                  horizontal: 30.0,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const SizedBox(height: 40),
                      CustomTextField(
                        labelText: widget.labelText,
                        controller: _codeController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return S.of(context).enterCodeError;
                          }
                          if (value.length != 6) {
                            return S.of(context).codeMustBe6Digits;
                          }
                          if (int.tryParse(value) == null) {
                            return S.of(context).codeMustBeNumbers;
                          }
                          return null;
                        },
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 80),
                      SizedBox(
                        width: double.infinity,
                        child: MainButton(
                          text: widget.buttonText,
                          onPressed: _handlePress,
                        ),
                      ),
                      if (widget.showResendButton) ...[
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: _handleResendPress,
                            child: Text(
                              S.of(context).resendCode,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    decoration: TextDecoration.underline,
                                  ),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 130),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
                            child: Text(
                              widget.hintText,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        // Кнопка назад зафиксирована сверху
        Positioned(
          top: 0,
          left: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10.0),
              child: NavigationButton(onPressed: _handleBackPress),
            ),
          ),
        ),
      ],
    );
  }
}
