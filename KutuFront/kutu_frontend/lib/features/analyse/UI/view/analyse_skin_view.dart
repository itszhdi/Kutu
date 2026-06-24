import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/features/analyse/UI/widgets/nav_button_white.dart';
import 'package:path_provider/path_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:kutu_frontend/features/analyse/UI/widgets/face_camera_controls.dart';
import 'package:kutu_frontend/generated/l10n.dart';
import 'package:kutu_frontend/shared/widgets/frosted_glass_card.dart';
import 'package:kutu_frontend/shared/widgets/scan_face.dart';

class AnalyseSkinView extends StatefulWidget {
  const AnalyseSkinView({super.key});

  @override
  State<AnalyseSkinView> createState() => _FaceScanScreenState();
}

class _FaceScanScreenState extends State<AnalyseSkinView> {
  final InAppLocalhostServer _localhostServer = InAppLocalhostServer(
    documentRoot: 'assets/www',
    port: 8085,
  );
  InAppWebViewController? _webViewController;

  bool _isServerRunning = false;
  bool _isUploading = false;
  Uint8List? _capturedImage;

  @override
  void initState() {
    super.initState();
    _initServerAndPermissions();
  }

  Future<void> _initServerAndPermissions() async {
    if (!_localhostServer.isRunning()) {
      await [Permission.camera].request();
      try {
        await _localhostServer.start();
        setState(() => _isServerRunning = true);
      } catch (e) {
        debugPrint("Server error: $e");
      }
    } else {
      setState(() => _isServerRunning = true);
    }
  }

  @override
  void dispose() {
    _localhostServer.close();
    super.dispose();
  }

  Future<File> _createFileFromBytes(Uint8List bytes) async {
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/face_scan_temp.png');
    await file.writeAsBytes(bytes);
    return file;
  }

  void _takePhoto() {
    _webViewController?.evaluateJavascript(source: "window.triggerCapture();");
  }

  void _onImageReceived(String base64Image) {
    String pureBase64 = base64Image.split(',').last;
    setState(() => _capturedImage = base64Decode(pureBase64));
  }

  Future<void> _savePhoto() async {
    if (_capturedImage == null) return;
    setState(() => _isUploading = true);

    try {
      final imageFile = await _createFileFromBytes(_capturedImage!);

      if (!mounted) return;

      context.read<AccountBloc>().add(AccountPhotoUpdated(imageFile));
    } catch (e) {
      setState(() => _isUploading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(S.of(context).filePreparationError(e.toString()))));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AccountBloc, AccountState>(
      listenWhen: (previous, current) =>
          current.lastAction == AccountAction.updatePhoto,
      listener: (context, state) {
        if (state.status == AccountStatus.loading) {
          setState(() => _isUploading = true);
        } else if (state.status == AccountStatus.success) {
          setState(() => _isUploading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(S.of(context).photoUploadedSuccess)),
          );
          context.goNamed('report');
        } else if (state.status == AccountStatus.failure) {
          setState(() => _isUploading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? S.of(context).uploadError)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 10.0,
                ),
                child: Row(
                  children: [
                    NavigationButton(onPressed: () => context.pop()),
                    const Spacer(),
                  ],
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 30),
                  child: FrostedGlassCard(
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  if (!_isServerRunning)
                                    const Center(
                                      child: CircularProgressIndicator(),
                                    )
                                  else
                                    FaceCameraView(
                                      isServerRunning: _isServerRunning,
                                      capturedImage: _capturedImage,
                                      isUploading: _isUploading,
                                      onWebViewCreated: (controller) =>
                                          _webViewController = controller,
                                      onImageReceived: _onImageReceived,
                                    ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Align(
                            alignment: Alignment.centerLeft,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 16,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    S.of(context).skinWithoutMakeupHint,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onSurface,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),
                          FaceControlsView(
                            isImageCaptured: _capturedImage != null,
                            onTakePhoto: _takePhoto,
                            onRetakePhoto: () =>
                                setState(() => _capturedImage = null),
                            onSavePhoto: _savePhoto,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
