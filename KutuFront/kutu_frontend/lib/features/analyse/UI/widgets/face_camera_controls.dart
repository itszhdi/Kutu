import 'package:flutter/material.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/main_button.dart';

class FaceControlsView extends StatelessWidget {
  final bool isImageCaptured;
  final VoidCallback onTakePhoto;
  final VoidCallback onRetakePhoto;
  final VoidCallback onSavePhoto;

  const FaceControlsView({
    super.key,
    required this.isImageCaptured,
    required this.onTakePhoto,
    required this.onRetakePhoto,
    required this.onSavePhoto,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: Center(
        child: !isImageCaptured
            ? MainButton(text: S.of(context).takePhotoButton, onPressed: onTakePhoto)
            : Row(
                children: [
                  Expanded(
                    child: MainButton(
                      text: S.of(context).retakePhotoButton,
                      onPressed: onRetakePhoto,
                      backgroundColor: Theme.of(context).colorScheme.error,
                      foregroundColor: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: MainButton(
                      text: S.of(context).scanButton,
                      onPressed: onSavePhoto,
                      backgroundColor: Theme.of(context).colorScheme.onSurface,
                      foregroundColor: Theme.of(context).colorScheme.surface,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
