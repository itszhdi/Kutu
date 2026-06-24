import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kutu_frontend/features/analyse/UI/view/face_scan_view.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:kutu_frontend/features/account/UI/bloc/account_bloc.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class FaceScanPage extends StatefulWidget {
  const FaceScanPage({super.key});

  @override
  State<FaceScanPage> createState() => _FaceScanPageState();
}

class _FaceScanPageState extends State<FaceScanPage> {
  final InAppLocalhostServer _localhostServer = InAppLocalhostServer(
    documentRoot: 'assets/www',
    port: 8085,
  );
  InAppWebViewController? _webViewController;

  bool _isServerRunning = false;
  bool _showCamera = true;
  bool _isUploading = false;
  Uint8List? _capturedImage;

  @override
  void initState() {
    super.initState();
    _initServerAndPermissions();
  }

  Future<void> _initServerAndPermissions() async {
    await [Permission.camera].request();
    try {
      await _localhostServer.start();
      setState(() => _isServerRunning = true);
    } catch (e) {
      debugPrint("Server error: $e");
    }
  }

  @override
  void dispose() {
    _localhostServer.close();
    super.dispose();
  }

  void _takePhoto() => _webViewController?.evaluateJavascript(
    source: "window.triggerCapture();",
  );

  void _onImageReceived(String base64Image) {
    String pureBase64 = base64Image.split(',').last;
    setState(() => _capturedImage = base64Decode(pureBase64));
  }

  Future<void> _savePhoto() async {
    if (_capturedImage == null) return;

    try {
      final tempDir = await getTemporaryDirectory();
      File file = await File(
        '${tempDir.path}/face_scan_${DateTime.now().millisecondsSinceEpoch}.png',
      ).create();
      file.writeAsBytesSync(_capturedImage!);

      if (mounted) {
        context.read<AccountBloc>().add(AccountPhotoUpdated(file));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).loadingError(e.toString()))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AccountBloc, AccountState>(
      listener: (context, state) async {
        if (state.lastAction == AccountAction.updatePhoto) {
          if (state.status == AccountStatus.loading) {
            setState(() => _isUploading = true);
          } else {
            setState(() => _isUploading = false);

            if (state.status == AccountStatus.success) {
              setState(() {
                _showCamera = false;
                _webViewController = null;
              });

              await Future.delayed(const Duration(milliseconds: 1000));

              if (!mounted) return;
              context.go('/scan/choice', extra: state.analysisResult);

              setState(() {
                _showCamera = true;
                _capturedImage = null;
              });
            } else if (state.status == AccountStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    S.of(context).searchError(state.errorMessage ?? ''),
                  ),
                ),
              );
              setState(() => _showCamera = true);
            }
          }
        }
      },
      child: FaceScanView(
        isServerRunning: _isServerRunning,
        showCamera: _showCamera,
        isUploading: _isUploading,
        capturedImage: _capturedImage,
        onTakePhoto: _takePhoto,
        onRetakePhoto: () => setState(() => _capturedImage = null),
        onSavePhoto: _savePhoto,
        onWebViewCreated: (controller) => _webViewController = controller,
        onImageReceived: _onImageReceived,
      ),
    );
  }
}
