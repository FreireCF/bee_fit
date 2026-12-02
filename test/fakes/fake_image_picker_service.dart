import 'dart:typed_data';

import 'package:bee_fit/core/services/image_picker_service.dart';
import 'package:image_picker/image_picker.dart';

/// Câmera/galeria falsa: devolve [bytes] (ou `null` = cancelou).
class FakeImagePickerService extends ImagePickerService {
  FakeImagePickerService() : super(ImagePicker());

  Uint8List? bytes = Uint8List.fromList([0xFF, 0xD8, 0xFF]);
  final List<PhotoSource> requests = [];

  @override
  Future<Uint8List?> pick(PhotoSource source) async {
    requests.add(source);
    return bytes;
  }
}
