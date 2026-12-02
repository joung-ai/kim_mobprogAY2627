import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kim_mobprog/constants.dart';
import 'package:kim_mobprog/data/profile.dart';
import 'package:kim_mobprog/utils/count_formatter.dart';
import 'package:kim_mobprog/utils/date_formatter.dart';
import 'package:kim_mobprog/widgets/app_image.dart';
import 'package:kim_mobprog/widgets/custom_button.dart';
import 'package:kim_mobprog/widgets/custom_text.dart';
import 'package:kim_mobprog/widgets/post_card.dart';
import 'package:kim_mobprog/widgets/user_avatar.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // Rebuild so the content under the tabs changes with the selected tab.
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [_posts(), _about(), _photos()];

    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            SizedBox(height: ScreenUtil().setHeight(55)),
            _details(),
            SizedBox(height: ScreenUtil().setHeight(10)),
            TabBar(
              controller: _tabController,
              indicatorColor: fbDarkPrimary,
              tabs: [_tab('Posts'), _tab('About'), _tab('Photos')],
            ),
            tabs[_tabController.index],
          ],
        ),
      ),
    );
  }

  Widget _tab(String text) => Tab(
    child: CustomText(
      text: text,
      fontSize: ScreenUtil().setSp(15),
      color: Colors.black,
    ),
  );

  // Cover photo and profile picture
  Widget _header() {
    final coverHeight = ScreenUtil().setHeight(200);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        AppImage(
          path: profileCover,
          width: double.infinity,
          height: coverHeight,
          fallback: Container(
            height: coverHeight,
            color: fbLightPrimary,
          ),
        ),
        Positioned(
          bottom: -50,
          left: ScreenUtil().setWidth(20),
          child: Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: UserAvatar(
                  name: profileFullName,
                  imagePath: profileAvatar,
                  radius: 50,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.grey[300],
                  child: const Icon(
                    Icons.camera_alt,
                    size: 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Name, followers / following and the buttons
  Widget _details() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Enhancement 1: my name
          CustomText(
            text: profileFullName,
            fontSize: ScreenUtil().setSp(18),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: ScreenUtil().setHeight(10)),
          // Enhancement 2: followers and following
          Row(
            children: [
              _count(profileFollowers, 'Followers'),
              SizedBox(width: ScreenUtil().setWidth(8)),
              Icon(
                Icons.circle,
                size: ScreenUtil().setSp(5),
                color: Colors.grey,
              ),
              SizedBox(width: ScreenUtil().setWidth(8)),
              _count(profileFollowing, 'Following'),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(10)),
          Row(
            children: [
              CustomButton(buttonName: 'Follow', onPressed: () {}),
              SizedBox(width: ScreenUtil().setWidth(10)),
              CustomButton(buttonName: 'Message', onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _count(int value, String label) {
    return Row(
      children: [
        CustomText(
          text: formatCount(value),
          fontSize: ScreenUtil().setSp(15),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        SizedBox(width: ScreenUtil().setWidth(5)),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(15),
          color: Colors.grey,
        ),
      ],
    );
  }

  // Enhancement 3: wall posts reuse PostCard (formerly newsfeed_card)
  Widget _posts() {
    return Column(
      children: [
        for (final post in profilePosts)
          PostCard(
            userName: profileFullName,
            avatarImage: profileAvatar,
            postContent: post.content,
            date: formatDate(post.date),
            numOfLikes: post.likes,
            numOfComments: post.comments,
            numOfShares: post.shares,
            imagePath: post.imagePath,
          ),
      ],
    );
  }

  // Enhancement 4: About tab
  Widget _about() {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setWidth(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtil().setWidth(10),
              vertical: ScreenUtil().setHeight(5),
            ),
            child: CustomText(
              text: 'About $profileName',
              fontSize: ScreenUtil().setSp(16),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          for (final item in profileAbout)
            ListTile(
              leading: Icon(item.icon, color: fbSecondary),
              title: CustomText(
                text: item.title,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.grey[700]!,
              ),
              subtitle: CustomText(
                text: item.subtitle,
                fontSize: ScreenUtil().setSp(14),
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      ),
    );
  }

  // Enhancement 5: Photos tab using GridView
  Widget _photos() {
    return GridView.builder(
      // The page already scrolls, so the grid only takes the space it needs.
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(ScreenUtil().setWidth(10)),
      itemCount: profilePhotos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: ScreenUtil().setWidth(5),
        mainAxisSpacing: ScreenUtil().setWidth(5),
      ),
      itemBuilder: (context, index) => ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: AppImage(path: profilePhotos[index]),
      ),
    );
  }
}
