import 'package:flutter/material.dart';

import 'lotus_mark.dart';

/// Image.asset(BoxFit.cover) that falls back to a maroon/gold gradient with a
/// lotus mark, so a missing file can never break the layout.
class AppImage extends StatelessWidget {
  final String path;
  final BoxFit fit;
  final double? width;
  final double? height;

  const AppImage(
    this.path, {
    super.key,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      fit: fit,
      width: width ?? double.infinity,
      height: height ?? double.infinity,
      errorBuilder: (_, _, _) => const _Fallback(),
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6D1B2B), Color(0xFF8A3A3A), Color(0xFFC8A24A)],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final side =
              (c.biggest.shortestSide.isFinite ? c.biggest.shortestSide : 120) *
              .45;
          return Center(
            child: LotusMark(
              size: side.clamp(24.0, 96.0),
              color: Colors.white70,
            ),
          );
        },
      ),
    );
  }
}
