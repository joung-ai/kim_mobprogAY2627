import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kim_mobprog/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

/// Image area of a post. Works with asset and network images.
class PostImage extends StatelessWidget {
  const PostImage({super.key, required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    final height = ScreenUtil().setHeight(250);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(5)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(5)),
        child: AppImage(
          path: imagePath,
          width: double.infinity,
          height: height,
          // Placeholder instead of crashing if the picture is missing.
          fallback: Container(
            width: double.infinity,
            height: height,
            color: Colors.grey[300],
            child: Icon(
              Icons.broken_image,
              color: Colors.grey,
              size: ScreenUtil().setSp(40),
            ),
          ),
        ),
      ),
    );
  }
}
