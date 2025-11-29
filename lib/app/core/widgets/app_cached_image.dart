import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../gen/assets.gen.dart';

class AppImage extends StatelessWidget {
  final String? imageUrl;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Color? colorFilterColor;
  final BlendMode? blendMode;
  final Widget? placeholder;
  final Widget? errorWidget;
  final BorderRadius? borderRadius;

  const AppImage({
    required Key key,
    this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.colorFilterColor,
    this.blendMode,
    this.placeholder,
    this.errorWidget,
    this.borderRadius,
  }) : super(key: key);

  bool _isValidUrl(String? url) {
    if (url == null || url.isEmpty) return false;
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && uri.host.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isValidUrl(imageUrl)) {
      return ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.zero,
        child: SizedBox(
          width: width,
          height: height,
          child: errorWidget ??
              Image.asset(
                Assets.images.logo.path,
                fit: BoxFit.fill,
              ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: imageUrl!,
        // memCacheWidth: width?.round(),
        // memCacheHeight: height?.round(),
        height: height,
        width: width,
        fit: fit,
        placeholder: (context, url) =>
            placeholder ?? const Center(child: CircularProgressIndicator()),
        errorWidget: (context, url, error) =>
            errorWidget ??
            Image.asset(
              Assets.images.logo.path,
              fit: BoxFit.fill,
            ),
      ),
    );
  }
}
