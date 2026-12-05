import 'dart:io';

import 'package:casttime/features/image/presentation/widgets/imageviewer_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class ImageGalleryWidget extends StatefulWidget {
  final bool dragHandle;
  final List<String> imageUrls;

  const ImageGalleryWidget({
    super.key,
    required this.imageUrls,
    this.dragHandle = false,
  });

  @override
  State<ImageGalleryWidget> createState() => _ImageGalleryWidgetState();
}

class _ImageGalleryWidgetState extends State<ImageGalleryWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<String> imageUrls = widget.imageUrls;
    if (imageUrls.isEmpty) return const SizedBox.shrink();
    bool dragHandle = widget.dragHandle;

    if (!dragHandle && !isMobile()) {
      const maxExtent = 180.0;
      const spacing = 12.0;

      return LayoutBuilder(
        builder: (context, constraints) {
          final columns = (constraints.maxWidth / (maxExtent + spacing)).ceil();
          final tileWidth =
              (constraints.maxWidth - spacing * (columns - 1)) / columns;
          final rows = (imageUrls.length / columns).ceil();
          final height = rows * tileWidth + (rows - 1) * spacing;

          return SizedBox(
            height: height,
            child: GridView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(), // wichtig im ListView
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 180, // 🔥 max Breite pro Bild
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1, // quadratisch
              ),
              itemCount: imageUrls.length,
              itemBuilder: (context, index) {
                final url = imageUrls[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        opaque: false,
                        pageBuilder: (_, _, _) => ImageGalleryViewer(
                          imageUrls: imageUrls,
                          initialIndex: index,
                        ),
                      ),
                    );
                  },
                  child: Hero(
                    tag: url,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(url, fit: BoxFit.cover),
                    ),
                  ),
                );
              },
            ),
          );
        },
      );
    } else {
      return SizedBox(
        height: 160,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: imageUrls.length,
          separatorBuilder: (_, _) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            final url = imageUrls[index];

            return GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    opaque: false,
                    pageBuilder: (_, _, _) => ImageGalleryViewer(
                      imageUrls: imageUrls,
                      initialIndex: index,
                    ),
                  ),
                );
              },
              child: Hero(
                tag: url,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    url,
                    width: 160,
                    height: 160,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            );
          },
        ),
      );
    }
  }

  bool isMobile() {
    if (kIsWeb) return false;

    // Mobile Portrait → BottomSheet
    return (Platform.isAndroid || Platform.isIOS);
  }
}
