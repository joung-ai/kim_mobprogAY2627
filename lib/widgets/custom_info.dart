import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kim_mobprog/constants.dart';
import 'package:kim_mobprog/utils/date_formatter.dart';
import 'package:kim_mobprog/widgets/custom_text.dart';
import 'package:kim_mobprog/widgets/user_avatar.dart';
import 'package:material_ui/material_ui.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.date,
    this.avatarImage,
    this.isRead = true,
  });

  final String name;
  final String post;
  final String description;
  final DateTime? date;
  final String? avatarImage;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    return Container(
      // New (unread) notifications get a light background.
      color: isRead ? Colors.white : fbTextColorWhite,
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          UserAvatar(name: name, imagePath: avatarImage, radius: 20),
          SizedBox(width: ScreenUtil().setSp(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Post: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
                if (date != null)
                  CustomText(
                    text: formatDate(date!),
                    fontSize: ScreenUtil().setSp(11),
                    color: fbSecondary,
                    fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                  ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
