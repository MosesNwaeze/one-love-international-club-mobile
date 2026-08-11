import 'dart:convert';

import 'package:image_picker/image_picker.dart';

class ImageUtils {
  static Future<String> toBase64Url(XFile file) async {
    final bytes = await file.readAsBytes();
    return base64UrlEncode(bytes);
  }
}
