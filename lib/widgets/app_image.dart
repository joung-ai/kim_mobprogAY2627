import 'package:material_ui/material_ui.dart';

/// Enhancement 1: shows an asset image or a network image.
/// Shows the fallback when the path is empty or the image cannot load.
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  final String? path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? fallback;

  static bool isNetwork(String path) =>
      path.startsWith('http://') || path.startsWith('https://');

  static bool isEmptyPath(String? path) => path == null || path.trim().isEmpty;

  Widget _fallback() =>
      fallback ??
      Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        alignment: Alignment.center,
        child: const Icon(Icons.broken_image, color: Colors.grey),
      );

  @override
  Widget build(BuildContext context) {
    if (isEmptyPath(path)) return _fallback();

    final src = path!.trim();
    Widget onError(BuildContext context, Object error, StackTrace? stack) =>
        _fallback();

    if (isNetwork(src)) {
      return Image.network(
        src,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: onError,
        // Grey box while the picture is downloading.
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : Container(width: width, height: height, color: Colors.grey[200]),
      );
    }

    return Image.asset(
      src,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: onError,
    );
  }
}
