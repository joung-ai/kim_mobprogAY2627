import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kim_mobprog/data/notifications.dart';
import 'package:kim_mobprog/utils/date_formatter.dart';
import 'package:kim_mobprog/widgets/custom_info.dart';
import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      // Builds one CustomInfo for each item in the list (scrollable).
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return CustomInfo(
            name: notification.name,
            post: notification.post,
            description: notification.description,
            date: formatDate(notification.date),
            numOfLikes: notification.numOfLikes,
            imageUrl: notification.imageUrl,
            avatarImage: notification.profileImagePath,
          );
        },
      ),
    );
  }
}
