import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class ImagePickerService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickAndCropImage(
    BuildContext context, {
    required bool isOcr,
    ImageSource source = ImageSource.camera,
  }) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 80,
      );

      if (pickedFile == null) return null;

      final s = S.of(context);
      final cropTitle = isOcr ? s.cropOcrTitle : s.cropImageTitle;

      final croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedFile.path,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: cropTitle,
            toolbarColor: Theme.of(context).colorScheme.onSurface,
            toolbarWidgetColor: Theme.of(context).colorScheme.surface,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
          ),
          IOSUiSettings(
            title: cropTitle,
            aspectRatioPresets: [
              CropAspectRatioPreset.square,
              CropAspectRatioPreset.ratio3x2,
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.ratio4x3,
              CropAspectRatioPreset.ratio16x9,
            ],
          ),
        ],
      );

      if (croppedFile != null) {
        return File(croppedFile.path);
      }
      return null;
    } on PlatformException catch (e) {
      debugPrint('Image picker permission error: $e');
      if (context.mounted) {
        final errorMessage = source == ImageSource.camera
            ? S.of(context).permissionCameraError
            : S.of(context).permissionGalleryError;

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorMessage)));
      }
      return null;
    } catch (e) {
      debugPrint('Неизвестная ошибка: $e');
      return null;
    }
  }
}
