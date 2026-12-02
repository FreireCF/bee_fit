import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'image_picker_service.g.dart';

/// De onde vem a foto da refeição (T11).
enum PhotoSource { camera, gallery }

@Riverpod(keepAlive: true)
ImagePickerService imagePickerService(Ref ref) =>
    ImagePickerService(ImagePicker());

/// Câmera e galeria (spec §4.2): JPEG com no máximo 1024 px de largura e
/// qualidade 80.
///
/// A foto nunca é guardada: os bytes são lidos e o arquivo temporário que o
/// `image_picker` cria é apagado na hora.
class ImagePickerService {
  ImagePickerService(this._picker);

  static const double maxWidth = 1024;
  static const int imageQuality = 80;

  final ImagePicker _picker;

  /// Bytes da foto, ou `null` se o usuário cancelou.
  Future<Uint8List?> pick(PhotoSource source) async {
    final file = await _picker.pickImage(
      source: source == PhotoSource.camera
          ? ImageSource.camera
          : ImageSource.gallery,
      maxWidth: maxWidth,
      imageQuality: imageQuality,
      requestFullMetadata: false,
    );
    if (file == null) return null;
    final bytes = await file.readAsBytes();
    if (!kIsWeb) {
      try {
        await File(file.path).delete();
      } on FileSystemException catch (e) {
        debugPrint('Não foi possível apagar a foto temporária: $e');
      }
    }
    return bytes;
  }
}
