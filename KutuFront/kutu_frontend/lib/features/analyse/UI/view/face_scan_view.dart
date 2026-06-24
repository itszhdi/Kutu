import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'package:kutu_frontend/features/analyse/UI/widgets/face_camera_controls.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/scan_face.dart';
import 'package:kutu_frontend/shared/widgets/app_bar.dart';

class FaceScanView extends StatelessWidget {
  final bool isServerRunning;
  final bool showCamera;
  final bool isUploading;
  final Uint8List? capturedImage;
  final VoidCallback onTakePhoto;
  final VoidCallback onRetakePhoto;
  final VoidCallback onSavePhoto;
  final Function(InAppWebViewController) onWebViewCreated;
  final Function(String) onImageReceived;

  const FaceScanView({
    super.key,
    required this.isServerRunning,
    required this.showCamera,
    required this.isUploading,
    required this.capturedImage,
    required this.onTakePhoto,
    required this.onRetakePhoto,
    required this.onSavePhoto,
    required this.onWebViewCreated,
    required this.onImageReceived,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: const CustomAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: showCamera
                    ? FaceCameraView(
                        isServerRunning: isServerRunning,
                        capturedImage: capturedImage,
                        isUploading: isUploading,
                        onWebViewCreated: onWebViewCreated,
                        onImageReceived: onImageReceived,
                      )
                    : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 20),
                            Text(S.of(context).processingResults),
                          ],
                        ),
                      ),
              ),

              if (showCamera) ...[
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: colors.onSurface.withOpacity(0.7),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        S.of(context).skinWithoutMakeupHint,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: colors.onSurface.withOpacity(0.8),
                        ),
                      ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 20),
              FaceControlsView(
                isImageCaptured: capturedImage != null,
                onTakePhoto: onTakePhoto,
                onRetakePhoto: onRetakePhoto,
                onSavePhoto: onSavePhoto,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
