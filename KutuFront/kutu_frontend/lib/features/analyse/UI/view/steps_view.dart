import 'package:flutter/material.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';
import 'package:kutu_frontend/shared/widgets/navigation_button.dart';

class SkinAnalysisIntroView extends StatelessWidget {
  final VoidCallback onStartPressed;
  final VoidCallback onBackPressed;
  final VoidCallback onLoginPressed;

  const SkinAnalysisIntroView({
    super.key,
    required this.onStartPressed,
    required this.onBackPressed,
    required this.onLoginPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.only(top: 140, bottom: 20),
          child: FrostedGlassCard(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 55.0,
                horizontal: 30.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(S.of(context).analysisSkinTitle, style: textTheme.displayMedium),
                  const SizedBox(height: 50),

                  _StepItem(
                    number: '1',
                    title: S.of(context).introStep1Title,
                    description: S.of(context).introStep1Desc,
                    isLast: false,
                  ),
                  _StepItem(
                    number: '2',
                    title: S.of(context).introStep2Title,
                    description: S.of(context).introStep2Desc,
                    isLast: false,
                  ),
                  _StepItem(
                    number: '3',
                    title: S.of(context).introStep3Title,
                    description: S.of(context).introStep3Desc,
                    isLast: true,
                  ),

                  const SizedBox(height: 65),

                  SizedBox(
                    width: double.infinity,
                    child: MainButton(
                      text: S.of(context).forwardButton,
                      onPressed: onStartPressed,
                    ),
                  ),

                  const SizedBox(height: 35),

                  Center(
                    child: InkWell(
                      onTap: onLoginPressed,
                      child: Text(
                        S.of(context).linkSignIn,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onSurface,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        Positioned(
          top: 0,
          left: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10.0),
              child: NavigationButton(onPressed: onBackPressed),
            ),
          ),
        ),
      ],
    );
  }
}

class _StepItem extends StatelessWidget {
  final String number;
  final String title;
  final String description;
  final bool isLast;

  const _StepItem({
    required this.number,
    required this.title,
    required this.description,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: colors.onSurface,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  number,
                  style: TextStyle(
                    color: colors.surface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: CustomPaint(
                    painter: _DashedLinePainter(
                      color: colors.onSurface.withOpacity(0.3),
                    ),
                    size: const Size(0.5, double.infinity),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    description,
                    style: TextStyle(color: colors.onSurface, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    const double dashHeight = 5;
    const double dashSpace = 3;
    double startY = 5;

    while (startY < size.height - 5) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
