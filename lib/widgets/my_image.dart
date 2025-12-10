import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class MyImage extends StatelessWidget {
  final String? path;
  final String? defaultPath;
  final BoxFit? fit;
  final double? width;
  final double? height;
  final double? scale;
  final Color? color;

  const MyImage({
    Key? key,
    this.path,
    this.defaultPath,
    this.fit,
    this.height,
    this.width,
    this.scale,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool asset = false;
    if (defaultPath != null &&
        defaultPath!.contains(RegExp(r'http', caseSensitive: false))) {
      asset = true;
    }

    if (path != null && path!.contains(RegExp(r'http', caseSensitive: false))) {
      return CachedNetworkImage(
        height: height,
        width: width,
        
        fit: fit,
        color: color,
        errorWidget: (context, url, error) {
          return Image.asset(
            height: height,
            width: width,
            scale: scale,
            color: color,
            fit: fit,
            !asset
                ? defaultPath ?? 'assets/images/charctars/Group_1321317292.png'
                : 'assets/images/charctars/Group_1321317292.png',

          );
        },
        progressIndicatorBuilder: (context, url, progress) => Center(
          child: Image.asset('assets/images/loading.png'),
        ),
        imageUrl: path!,
      );
    } else {
      return Image.asset(
        height: height,
        width: width,
        scale: scale,
        color: color,
        fit: fit,
        !asset
            ? defaultPath ?? 'assets/images/charctars/Group_1321317292.png'
            : 'assets/images/charctars/Group_1321317292.png',
      );
    }
  }

  myImageProvider() {
    bool asset = false;
    if (defaultPath != null &&
        defaultPath!.contains(RegExp(r'http', caseSensitive: false))) {
      asset = true;
    }
    if (path != null && path!.contains(RegExp(r'http', caseSensitive: false))) {
      return CachedNetworkImageProvider(path!);
    } else {
      return AssetImage(
        !asset
            ? defaultPath ?? 'assets/images/charctars/Group_1321317292.png'
            : 'assets/images/charctars/Group_1321317292.png',
      );
    }
  }
}
