import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kim_mobprog/widgets/app_image.dart';
import 'package:kim_mobprog/constants.dart';
import 'package:kim_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

/// Shows the profile picture (asset or network).
/// Falls back to the user's initial when the picture is empty or cannot load.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.name,
    this.imagePath,
    this.radius = 18,
  });

  final String name;
  final String? imagePath;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final size = ScreenUtil().setSp(radius);
    final trimmed = name.trim();

    final initial = CircleAvatar(
      radius: size,
      backgroundColor: fbSecondary,
      child: CustomText(
        text: trimmed.isNotEmpty ? trimmed[0].toUpperCase() : '?',
        fontSize: size,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );

    if (AppImage.isEmptyPath(imagePath)) return initial;

    return ClipOval(
      child: Container(
        width: size * 2,
        height: size * 2,
        color: fbLightPrimary,
        child: AppImage(
          path: imagePath,
          width: size * 2,
          height: size * 2,
          fallback: initial,
        ),
      ),
    );
  }
}
