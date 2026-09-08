import 'package:flutter/material.dart';
import '../../core/utils/platform_file.dart';

/// Cross-platform image viewer handling local files on mobile/desktop and network/blob on web.
class CivicImageView extends StatelessWidget {
  final String path;
  final BoxFit fit;
  final Widget? errorWidget;

  const CivicImageView({
    super.key,
    required this.path,
    this.fit = BoxFit.cover,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    return PlatformFileHelper.buildImage(
      path: path,
      fit: fit,
      errorWidget: errorWidget,
    );
  }
}
