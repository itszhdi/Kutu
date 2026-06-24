import 'package:flutter/material.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';
import 'package:kutu_frontend/shared/widgets/custom_dropdown_field.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class HelpView extends StatefulWidget {
  final String userEmail;
  final Future<void> Function(String category, String email, String message)
  onSendMessage;

  const HelpView({
    super.key,
    required this.userEmail,
    required this.onSendMessage,
  });

  @override
  State<HelpView> createState() => _HelpViewState();
}

class _HelpViewState extends State<HelpView> {
  final _formKey = GlobalKey<FormState>();
  final _messageController = TextEditingController();
  String? _selectedCategory;
  bool _isSending = false;
  bool _isSent = false;

  List<String> _categories = [];
  List<Map<String, String>> _faqItems = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final s = S.of(context);
    _categories = [
      s.faqTechProblem,
      s.faqCompositionError,
      s.faqImprovementSuggestion,
      s.faqOther,
    ];
    _faqItems = [
      {'question': s.faqQ1, 'answer': s.faqA1},
      {'question': s.faqQ2, 'answer': s.faqA2},
      {'question': s.faqQ3, 'answer': s.faqA3},
      {'question': s.faqQ4, 'answer': s.faqA4},
      {'question': s.faqQ5, 'answer': s.faqA5},
      {'question': s.faqQ6, 'answer': s.faqA6},
    ];
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  BoxDecoration _cardDeco(BuildContext context) => BoxDecoration(
    color: Theme.of(context).colorScheme.surface,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
        blurRadius: 16,
        offset: const Offset(0, 4),
      ),
    ],
  );

  InputDecoration _inputDeco(BuildContext context, {required String hint}) =>
      InputDecoration(
        hintText: hint,
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.04),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.2),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.15),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.error),
        ),
        contentPadding: const EdgeInsets.all(16),
      );

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: LayerAppBar(title: s.helpTitle),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: 80,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionLabel(s.faqTitle),
            const SizedBox(height: 12),
            _buildFAQList(),
            const SizedBox(height: 32),
            _SectionLabel(s.askQuestionButton),
            const SizedBox(height: 6),
            Text(
              s.notFoundAnswerText,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            const SizedBox(height: 16),
            _buildSupportForm(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQList() {
    return Container(
      decoration: _cardDeco(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: ListView.separated(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _faqItems.length,
          separatorBuilder: (_, __) => Divider(
            height: 1,
            color: Theme.of(context).colorScheme.outline.withOpacity(0.1),
            indent: 16,
            endIndent: 16,
          ),
          itemBuilder: (context, index) {
            return Theme(
              data: Theme.of(
                context,
              ).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                tilePadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                leading: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
                title: Text(
                  _faqItems[index]['question']!,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
                iconColor: Theme.of(context).colorScheme.outline,
                collapsedIconColor: Theme.of(context).colorScheme.outline,
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 48),
                    child: Text(
                      _faqItems[index]['answer']!,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withOpacity(0.4),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSupportForm() {
    final s = S.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDeco(context),
      child: _isSent
          ? _buildSuccessView()
          : Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomDropdownField(
                    labelText: s.questionCategoryLabel,
                    value: _selectedCategory,
                    items: _categories,
                    onChanged: (val) => setState(() => _selectedCategory = val),
                    validator: (val) =>
                        val == null ? s.faqCategoryValidator : null,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    s.messageLabel,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _messageController,
                    maxLines: 5,
                    style: Theme.of(context).textTheme.bodyMedium,
                    validator: (val) =>
                        val == null || val.isEmpty ? s.enterMessageError : null,
                    decoration: _inputDeco(context, hint: s.messageLabel),
                  ),
                  const SizedBox(height: 24),
                  MainButton(
                    text: s.sendQuestionButton,
                    onPressed: _submitForm,
                    isLoading: _isSending,
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSuccessView() {
    final s = S.of(context);
    return Column(
      children: [
        const SizedBox(height: 8),
        Icon(
          Icons.check_circle_outline_rounded,
          size: 56,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Text(
          s.helpThankYouTitle,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        Text(
          s.helpThankYouBody(widget.userEmail),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSending = true);
      try {
        await widget.onSendMessage(
          _selectedCategory ?? '',
          widget.userEmail,
          _messageController.text.trim(),
        );
        if (!mounted) return;
        _messageController.clear();
        setState(() {
          _selectedCategory = null;
          _isSending = false;
          _isSent = true;
        });
      } catch (_) {
        if (!mounted) return;
        setState(() => _isSending = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(S.of(context).helpSendError),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Theme.of(context).colorScheme.onSurface,
    ),
  );
}
