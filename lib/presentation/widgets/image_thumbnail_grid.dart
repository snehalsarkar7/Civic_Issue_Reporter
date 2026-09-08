import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'civic_image_view.dart';
import 'full_screen_image_viewer.dart';

/// Grid/Horizontal list of photo thumbnails with delete and preview support.
class ImageThumbnailGrid extends StatelessWidget {
  final List<String> imagePaths;
  final Function(int index)? onDelete;
  final VoidCallback? onAdd;
  final int maxImages;
  final bool isEditable;

  const ImageThumbnailGrid({
    super.key,
    required this.imagePaths,
    this.onDelete,
    this.onAdd,
    this.maxImages = 5,
    this.isEditable = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: imagePaths.length + (isEditable && imagePaths.length < maxImages ? 1 : 0),
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          // Add Photo button card at the end
          if (isEditable && index == imagePaths.length) {
            return InkWell(
              onTap: onAdd,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primaryLight.withValues(alpha: 0.4),
                    style: BorderStyle.solid,
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_a_photo_outlined,
                      color: AppColors.primaryLight,
                      size: 28,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Add Photo',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryLight,
                      ),
                    ),
                    Text(
                      '(${imagePaths.length}/$maxImages)',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.primaryLight.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final path = imagePaths[index];

          return Stack(
            clipBehavior: Clip.none,
            children: [
              // Image Thumbnail
              GestureDetector(
                onTap: () => FullScreenImageViewer.open(context, imagePaths, initialIndex: index),
                child: Hero(
                  tag: 'img_hero_${path}_$index',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: 110,
                      height: 110,
                      color: Colors.grey.shade200,
                      child: CivicImageView(path: path),
                    ),
                  ),
                ),
              ),

              // Delete Button (if editable)
              if (isEditable && onDelete != null)
                Positioned(
                  top: -6,
                  right: -6,
                  child: GestureDetector(
                    onTap: () => onDelete!(index),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
