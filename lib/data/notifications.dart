import 'package:kim_mobprog/data/posts.dart';

/// One notification on the notification screen.
class NotificationItem {
  final String name;
  final String? profileImagePath;
  final String post;
  final String description;
  final DateTime date;
  final bool isRead;
  final int numOfLikes;
  final String imageUrl;

  const NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    this.profileImagePath,
    this.isRead = false,
    this.numOfLikes = 0,
    this.imageUrl = '',
  });
}

const List<String> _actions = [
  'liked your post',
  'commented on your post',
  'shared your post',
  'reacted to your photo',
  'mentioned you in a comment',
];

/// 20 notifications are made from the posts list and the actions above,
/// so they do not have to be written one by one.
final List<NotificationItem> notifications = List.generate(20, (index) {
  final post = posts[index % posts.length];
  return NotificationItem(
    name: post.userName,
    profileImagePath: post.profileImagePath,
    post: post.postContent,
    description: _actions[index % _actions.length],
    date: DateTime.now().subtract(Duration(minutes: 15 + index * 95)),
    // The first 5 are new (unread).
    isRead: index >= 5,
    numOfLikes: post.numOfLikes,
    imageUrl: post.imagePath ?? '',
  );
});
