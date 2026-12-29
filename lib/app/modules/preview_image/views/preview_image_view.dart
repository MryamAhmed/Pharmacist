import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/enums/image_types.dart';
import '../../../core/utliz/close_route.dart';
import '../../../core/values/app_colors.dart';
import '../../../core/widgets/app_cached_image.dart';
import '../controllers/preview_image_controller.dart';

class PreviewImageView extends GetView<PreviewImageController> {
  const PreviewImageView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: const IconButton(
          icon: Icon(Icons.close, color: AppColors.whiteText),
          onPressed: closeRoute,
        ),
      ),
      body: GestureDetector(
        onDoubleTap: controller.toggleZoom,
        child: InteractiveViewer(
          maxScale: 4,
          child: GetBuilder<PreviewImageController>(
          builder: (controller) {
            return AnimatedScale(
              scale: controller.isZoomed ? 3.0 : 1.0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: Center(
                child: controller.imageUrl == null
                    ? const SizedBox.shrink()
                    : controller.imageType == ImageTypes.file
                    ? Image.file(
                        File(controller.imageUrl!),
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.broken_image_outlined,
                              color: AppColors.whiteText,
                              size: 64,
                            ),
                      )
                    : AppImage(
                        imageUrl: controller.imageUrl,
                        fit: BoxFit.contain,
                      ),
              ),
            );
          },
          ),
        ),
      ),
    );
  }
}
