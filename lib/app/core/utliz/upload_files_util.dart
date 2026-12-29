import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:mime/mime.dart';

import '../values/localization/local_keys.dart';
import 'custom_snackbar.dart';

class UploadFilesUtils {
  static const int defaultMaxSizeInMB = 10;
  static const List<String> documentExtensions = ['pdf', 'jpg', 'jpeg', 'png'];
  static const String _tempFolder = 'decoded_uploads';
  static int _fileSequence = 0;

  static Future<List<PlatformFile>?> uploadFile({
    bool uploadMultiple = false,
    List<String>? allowedExtensions,
    int? maxSizeInMB = defaultMaxSizeInMB,
    String? sizeLimitMessage,
    bool isImage = false,
  }) async {
    // FileType.custom fails on iOS without extensions; images take none.
    final List<String>? extensions = isImage
        ? null
        : (allowedExtensions ?? documentExtensions);
    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: uploadMultiple,
      type: isImage ? FileType.image : FileType.custom,
      allowedExtensions: extensions,
      withReadStream: false,
      withData: false,
    );

    if (result == null || result.files.isEmpty) return null;

    // Some Android pickers ignore the filter.
    if (extensions != null &&
        result.files.any(
          (f) => !extensions.contains(f.extension?.toLowerCase()),
        )) {
      showCustomSnackBar(title: LocalKeys.kPleaseUploadAnotherFile.tr);
      return null;
    }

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

  /// Writes a base64 value (or data URL) to a temporary file. Returns null when
  /// it is not base64, for example a web address. Delete the file with
  /// [deleteTempFile] once it is no longer shown.
  static Future<File?> base64ToFile(
    String base64String, {
    String? fileName,
  }) async {
    try {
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
      final bytes = base64Decode(pureBase64.trim());
      if (bytes.isEmpty) return null;

      // Detect extension from mime type
      String extension = 'bin';
      if (mimeType != null && mimeType.contains('/')) {
        extension = mimeType.split('/').last;
      }

      // Generate a file name that is unique even within one millisecond.
      final name =
          fileName ??
          'file_${DateTime.now().microsecondsSinceEpoch}'
              '_${_fileSequence++}.$extension';

      // Save to temp directory
      final tempDir = Directory('${Directory.systemTemp.path}/$_tempFolder');
      await tempDir.create(recursive: true);
      final file = File('${tempDir.path}/$name');

      await file.writeAsBytes(bytes);

      return file;
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  /// Only removes files created by [base64ToFile], never a user's own file.
  static Future<void> deleteTempFile(File? file) async {
    if (file == null || !file.parent.path.endsWith(_tempFolder)) return;
    try {
      if (await file.exists()) await file.delete();
    } catch (e) {
      log(e.toString());
    }
  }
}
