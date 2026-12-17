import 'package:get/get.dart';
import 'package:job_finder/app/core/enums/image_types.dart';

import '../../../core/values/localization/route_parameters.dart';

class PreviewImageController extends GetxController {
  String? imageUrl;
  ImageTypes? imageType;
  bool isZoomed = false;
  @override
  void onInit() {
    super.onInit();
    setImageUrl();
  }

  void setImageUrl() {
    imageUrl = Get.arguments?[RouteParameters.imageUrl];
    imageType = Get.arguments?[RouteParameters.imageType];
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void toggleZoom() {
    isZoomed = !isZoomed;
    update();
  }
}
