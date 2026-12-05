import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kim_mobprog/constants.dart';
import 'package:kim_mobprog/screens/detail_screen.dart';
import 'package:kim_mobprog/widgets/app_image.dart';
import 'package:kim_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,

    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String? avatarImage;
  final String name;
  final String post;
  final String description;

  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  // Enhancement 2: the notification icon is the picture of the user.
  // It shows the person icon when there is no picture or it cannot load.
  Widget _avatar() {
    final radius = ScreenUtil().setSp(25);
    final personIcon = CircleAvatar(radius: radius, child: icon);

    if (AppImage.isEmptyPath(avatarImage)) return personIcon;

    return ClipOval(
      child: AppImage(
        path: avatarImage,
        width: radius * 2,
        height: radius * 2,
        fallback: personIcon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          (atProfiles)
              ? print('Navigating to profile of $name')
              : Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: name,
                      postContent: post,
                      date: date,
                      numOfLikes: numOfLikes,
                      imageUrl: imageUrl,
                      profileImageUrl: avatarImage ?? '',
                    ),
                  ),
                );
        },
        child: Row(
          children: [
            _avatar(),
            SizedBox(width: ScreenUtil().setSp(10)),
            // Expanded keeps long text from pushing the icon off the screen.
            Expanded(
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: fbDarkPrimary,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: fbDarkPrimary,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: fbDarkPrimary,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
