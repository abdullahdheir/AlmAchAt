import 'dart:ui';

import 'package:flutter/material.dart';

class ImageViewWScreen extends StatelessWidget {
  final String imageUrl;

  const ImageViewWScreen({Key? key, required this.imageUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          alignment: Alignment.center,
          fit: StackFit.passthrough,
          children: [
            SizedBox.expand(
              child: ClipRect(
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: 10.0,
                    sigmaY: 10.0,
                  ),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
            ),
            Image.network(
              imageUrl,
              loadingBuilder: (context, child, loadingProgress) =>
                  loadingProgress?.expectedTotalBytes == loadingProgress?.expectedTotalBytes ? child : const Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      ),
    );
  }
}
