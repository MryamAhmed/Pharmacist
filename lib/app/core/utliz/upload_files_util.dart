import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

import '../values/localization/local_keys.dart';
import 'custom_snackbar.dart';

class UploadFilesUtils {
  static Future<List<PlatformFile>?> uploadFile({
    bool uploadMultiple = false,
    List<String>? allowedExtensions,
    int? maxSizeInMB,
    String? sizeLimitMessage,
    bool isImage = false,
  }) async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: uploadMultiple,
      type: isImage ? FileType.image : FileType.custom,
      allowedExtensions: allowedExtensions,
      withReadStream: false,
      withData: false,
    );

    if (result == null || result.files.isEmpty) return null;

    if (maxSizeInMB != null) {
      final int maxBytes = maxSizeInMB * 1024 * 1024;
      final List<PlatformFile> oversizedFiles = result.files
          .where((file) => file.size > maxBytes)
          .toList();

      if (oversizedFiles.isNotEmpty) {
        showCustomSnackBar(
          title: sizeLimitMessage ?? LocalKeys.kFileTooLarge.tr,
        );
        return null;
      }
    }

    return result.files;
  }

  static MultipartFile? convertPlatformFileToMultipart(
    PlatformFile? platformFile,
  ) {
    if (platformFile == null) return null;
    final filename = platformFile.name;
    if (platformFile.path != null) {
      return MultipartFile(platformFile.path, filename: filename);
    }
    if (platformFile.bytes != null) {
      return MultipartFile(platformFile.bytes!, filename: filename);
    }

    return null;
  }

  static String formatFileSize(int bytes) {
    const int kb = 1024;
    const int mb = 1024 * 1024;

    if (bytes >= mb) {
      return '${(bytes / mb).toStringAsFixed(1)} MB';
    } else {
      return '${(bytes / kb).toStringAsFixed(0)} KB';
    }
  }

  static Future<String?> platformFileToBase64DataUrl(PlatformFile file) async {
    List<int>? bytes = file.bytes;

    if (bytes == null && file.path != null) {
      bytes = await File(file.path!).readAsBytes();
    }

    if (bytes == null) return null;

    final base64String = base64Encode(bytes);

    final mimeType =
        lookupMimeType(file.name, headerBytes: bytes) ??
        'application/octet-stream';
    return "data:$mimeType;base64,$base64String";
  }

  static Future<File> base64ToFile(
    String base64String, {
    String? fileName,
  }) async {
    String? mimeType;
    String pureBase64 = base64String;

    // If contains metadata (data:...;base64,)
    if (base64String.contains('base64,')) {
      final parts = base64String.split(',');
      final meta = parts.first;
      pureBase64 = parts.last;

      final mimeMatch = RegExp(r'data:(.*?);base64').firstMatch(meta);
      mimeType = mimeMatch?.group(1);
    }

    // Decode bytes
    final bytes = base64Decode(pureBase64);

    // Detect extension from mime type
    String extension = 'bin';
    if (mimeType != null && mimeType.contains('/')) {
      extension = mimeType.split('/').last;
    }

    // Generate file name
    final name =
        fileName ?? 'file_${DateTime.now().millisecondsSinceEpoch}.$extension';

    // Save to temp directory
    final tempDir = Directory.systemTemp;
    final file = File('${tempDir.path}/$name');

    await file.writeAsBytes(bytes);

    return file;
  }
}
