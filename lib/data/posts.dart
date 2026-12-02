/// One post on the newsfeed.
class Post {
  final String userName;
  final String? profileImagePath;
  final String postContent;
  final DateTime date;
  final int numOfLikes;
  final int numOfComments;
  final int numOfShares;
  // A real picture for the post.
  final String? imagePath;
  // Shows a placeholder box when the post has no real picture yet.
  final bool hasPlaceholder;

  const Post({
    required this.userName,
    required this.postContent,
    required this.date,
    this.profileImagePath,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.imagePath,
    this.hasPlaceholder = false,
  });
}

DateTime _ago({int days = 0, int hours = 0, int minutes = 0}) => DateTime.now()
    .subtract(Duration(days: days, hours: hours, minutes: minutes));

/// All 10 posts are kept in one list. To add a post, add one item here.
final List<Post> posts = [
  Post(
    userName: 'Alberto Konsehal',
    profileImagePath: 'assets/images/bbm.jpg',
    postContent: 'Longanissa for sale #RespectMyPost',
    date: _ago(hours: 2),
    numOfLikes: 100,
    numOfComments: 12,
    numOfShares: 3,
  ),
  Post(
    userName: 'Aling Nena',
    profileImagePath: 'assets/images/sara.jpg',
    postContent: 'Pusa ko oh',
    date: _ago(hours: 5),
    numOfLikes: 300,
    numOfComments: 42,
    numOfShares: 5,
    imagePath: 'assets/images/kooki.jpg',
  ),
  Post(
    userName: 'Juan Dela Cruz',
    profileImagePath: 'https://i.pravatar.cc/150?img=12',
    postContent: 'Sino gising pa? #PuyatMode',
    date: _ago(minutes: 30),
    numOfLikes: 25,
    numOfComments: 8,
  ),
  Post(
    userName: 'Maria Clara',
    postContent: 'Kicking off the holiday season! #Christmas',
    date: _ago(days: 1),
    numOfLikes: 512,
    numOfComments: 64,
    numOfShares: 20,
    hasPlaceholder: true,
  ),
  Post(
    userName: 'Pedro Penduko',
    profileImagePath: '',
    postContent: 'Grabe ang traffic sa EDSA ngayon',
    date: _ago(days: 3),
    numOfLikes: 88,
    numOfComments: 30,
    numOfShares: 2,
  ),
  Post(
    userName: 'Tita Baby',
    profileImagePath: 'https://i.pravatar.cc/150?img=47',
    imagePath: 'https://picsum.photos/seed/plant/600/400',
    postContent: 'Bagong halaman ko #PlantTita',
    date: _ago(days: 4),
    numOfLikes: 140,
    numOfComments: 18,
    numOfShares: 4,
    hasPlaceholder: true,
  ),
  Post(
    userName: 'Kuya Jun',
    postContent: 'Basketball mamaya sa court, sino sasama?',
    date: _ago(days: 8),
    numOfLikes: 45,
    numOfComments: 22,
    numOfShares: 1,
  ),
  Post(
    userName: 'Ate Joy',
    profileImagePath: 'https://invalid.example/missing.jpg',
    postContent: 'First day ng OJT ko today!',
    date: _ago(days: 14),
    numOfLikes: 230,
    numOfComments: 51,
    numOfShares: 6,
  ),
  Post(
    userName: 'Mang Tomas',
    postContent: 'Sarado ang tindahan bukas. Salamat po!',
    date: _ago(days: 20),
    numOfLikes: 15,
    numOfComments: 3,
  ),
  Post(
    userName: 'Cardo Dalisay',
    postContent: 'Miss ko na si Kooki',
    date: _ago(days: 30),
    numOfLikes: 999,
    numOfComments: 120,
    numOfShares: 33,
    imagePath: 'assets/images/kooki.jpg',
  ),
];
