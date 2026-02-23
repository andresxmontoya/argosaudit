import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

class CaptureImageModule {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> captureImage() async {
    return await _picker.pickImage(source: ImageSource.camera);
  }
}
