import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class FaceCameraView extends StatelessWidget {
  final bool isServerRunning;
  final Uint8List? capturedImage;
  final bool isUploading;
  final Function(InAppWebViewController) onWebViewCreated;
  final Function(String) onImageReceived;

  const FaceCameraView({
    super.key,
    required this.isServerRunning,
    this.capturedImage,
    required this.isUploading,
    required this.onWebViewCreated,
    required this.onImageReceived,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (isServerRunning)
              InAppWebView(
                initialUrlRequest: URLRequest(
                  url: WebUri("http://localhost:8085/index.html"),
                ),
                initialSettings: InAppWebViewSettings(
                  isInspectable: true,
                  mediaPlaybackRequiresUserGesture: false,
                  allowsInlineMediaPlayback: true,
                  iframeAllow: "camera",
                ),
                onWebViewCreated: (controller) {
                  onWebViewCreated(controller);
                  controller.addJavaScriptHandler(
                    handlerName: 'onPhotoTaken',
                    callback: (args) => onImageReceived(args[0]),
                  );
                },
                onPermissionRequest: (controller, request) async {
                  return PermissionResponse(
                    resources: request.resources,
                    action: PermissionResponseAction.GRANT,
                  );
                },
              )
            else
              const Center(child: CircularProgressIndicator()),

            if (capturedImage != null)
              Image.memory(
                capturedImage!,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),

            if (isUploading)
              Container(
                color: Theme.of(context).colorScheme.onSurface,
                child: Center(
                  child: CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.surface,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
