import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppImage extends StatelessWidget {
  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;

  const AppImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    final devicePixelRatio = MediaQuery.devicePixelRatioOf(context);
    final memWidth = width != null
        ? (width! * devicePixelRatio).round()
        : null;

    Widget image = CachedNetworkImage(
      imageUrl: url ?? '',
      width: width,
      height: height,
      fit: fit,
      memCacheWidth: memWidth,
      fadeInDuration: const Duration(milliseconds: 200),
      placeholder: (context, url) =>
          placeholder ??
          _Skeleton(width: width, height: height),
      errorWidget: (context, url, error) =>
          errorWidget ??
          _ErrorPlaceholder(width: width, height: height),
      useOldImageOnUrlChange: true,
    );

    if (borderRadius != null) {
      image = ClipRRect(
        borderRadius: borderRadius!,
        child: image,
      );
    }
    return image;
  }
}

class _Skeleton extends StatelessWidget {
  final double? width;
  final double? height;
  const _Skeleton({this.width, this.height});

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        height: height,
        color: AppColors.grey200,
      );
}

class _ErrorPlaceholder extends StatelessWidget {
  final double? width;
  final double? height;
  const _ErrorPlaceholder({this.width, this.height});

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        height: height,
        color: AppColors.grey100,
        child: const Icon(
          Icons.broken_image_outlined,
          color: AppColors.grey400,
        ),
      );
}
