import 'package:material_ui/material_ui.dart';

/// All the profile details are kept here so they are easy to change.

// Enhancement 1: my name (shown in the AppBar and under the profile picture)
const String profileName = 'Kim';
const String profileFullName = 'Kim';

const String profileAvatar = 'assets/images/kooki.jpg';
const String profileCover = 'https://picsum.photos/seed/kwentuhan_cover/800/400';

// Enhancement 2: number of followers and following
const int profileFollowers = 1250;
const int profileFollowing = 348;

/// One post on my wall.
class ProfilePost {
  final String content;
  final DateTime date;
  final int likes;
  final int comments;
  final int shares;
  final String? imagePath;

  const ProfilePost({
    required this.content,
    required this.date,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.imagePath,
  });
}

// Enhancement 3: my wall posts
final List<ProfilePost> profilePosts = [
  ProfilePost(
    content: 'Finally finished our Flutter lab activity!',
    date: DateTime.now().subtract(const Duration(hours: 3)),
    likes: 87,
    comments: 12,
    shares: 2,
  ),
  ProfilePost(
    content: 'Si Kooki ulit',
    date: DateTime.now().subtract(const Duration(days: 2)),
    likes: 154,
    comments: 23,
    shares: 4,
    imagePath: 'assets/images/kooki.jpg',
  ),
  ProfilePost(
    content: 'Coffee and code',
    date: DateTime.now().subtract(const Duration(days: 9)),
    likes: 62,
    comments: 5,
    imagePath: 'https://picsum.photos/seed/coffee/600/400',
  ),
];

/// One line in the About tab.
class AboutItem {
  final IconData icon;
  final String title;
  final String subtitle;

  const AboutItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}

// Enhancement 4: about me
const List<AboutItem> profileAbout = [
  AboutItem(
    icon: Icons.school,
    title: 'Studies at',
    subtitle: 'My University',
  ),
  AboutItem(
    icon: Icons.menu_book,
    title: 'Course',
    subtitle: 'BS Information Technology',
  ),
  AboutItem(
    icon: Icons.home,
    title: 'Lives in',
    subtitle: 'Philippines',
  ),
  AboutItem(
    icon: Icons.favorite,
    title: 'Hobbies',
    subtitle: 'Coding, playing with my cat Kooki',
  ),
  AboutItem(
    icon: Icons.cake,
    title: 'Birthday',
    subtitle: 'January 1',
  ),
];

// Enhancement 5: photos for the Photos tab (assets, network and one empty)
const List<String> profilePhotos = [
  'assets/images/kooki.jpg',
  'https://picsum.photos/seed/photo1/300/300',
  'assets/images/sara.jpg',
  'https://picsum.photos/seed/photo2/300/300',
  'https://picsum.photos/seed/photo3/300/300',
  'assets/images/bbm.jpg',
  'https://picsum.photos/seed/photo4/300/300',
  'https://picsum.photos/seed/photo5/300/300',
  '',
];
