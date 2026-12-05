# kim_mobprog

A simple Facebook newsfeed made with Flutter.

## Lab Activity 1: discussion

**How did I add the Image to newsfeed_card.dart and make it show only when a post has an image?**

I made a widget called PostImage that shows a picture using Image.asset.

Each post can have an imagePath. If the post has an imagePath, the picture is shown. If the post has no imagePath, no picture is shown and only the text appears.

## Enhancements

1. Image widget: PostImage shows the picture of the post.
2. Avatar: UserAvatar shows the profile picture of the user, or the first letter of the name if there is no picture.
3. Like and Comment buttons: PostActionButton is one widget used for the Like, Comment and Share buttons.

-------------------------------------

## Lab Activity 2: discussion

**How did I make the posts and notifications efficiently?**

I put all the posts in one list in posts.dart, and all the notifications in one list in notifications.dart. The screens use ListView.builder, which makes one card for each item in the list. To add a new post, I only add one item to the list.

The 20 notifications are made with List.generate. It mixes the names from the posts with a few actions like liked your post or shared your post, so I did not have to type each notification one by one.

**How did I do the enhancements?**

1. Dynamic post: each post has its own number of likes, comments and shares, its own date, and it can have a picture, a placeholder, or nothing.
2. Dynamic AppBar title: the title changes when I go to another page, like Notifications or Profile.
3. More BottomNavigationBarItem: I added a Profile item with its own page.
4. App name: I changed the app name to kwentuhan.
5. Color palette: I changed the colors in constants.dart to the Uxintace purple and pink palette.

**Challenges and how I fixed them**

- every post needed a date. I saved a real date for each post and made a formatDate function that shows text like 2 hours ago or November 28.
- Picture, placeholder or none: I used if and else inside the card, so it shows the picture first, then the placeholder, and nothing if the post has neither.
- the pages and the titles must be in the same order as the bottom items, or the wrong page shows. I kept them in the same order.
- Long notification text pushed the icon off the screen. I fixed it by putting the text inside Expanded.

----------------------------------------------------

## Lab Activity 3: discussion

**How did I integrate the widgets to another screen?**

I reused the widgets I already made for the newsfeed and notifications in the Profile screen. The Posts tab uses PostCard (the old newsfeed_card), so my wall posts look the same as the posts in the newsfeed. The profile picture uses UserAvatar, and the Follow and Message buttons use CustomButton.

I put all my profile details (name, followers, following, posts, about and photos) in one file, profile.dart. The Profile screen and the AppBar title both read from this file, so I only change my name in one place.

**How did I do the enhancements?**

1. Name and images: the AppBar title and the profile show my name. I made an AppImage widget that checks if the path starts with http. If yes it uses Image.network, if not it uses Image.asset. If the path is empty or the picture cannot load, it shows a fallback. UserAvatar shows the first letter of the name as the fallback, so the newsfeed and notification screens work with asset, network and empty pictures.
2. Followers and following: the numbers come from profile.dart and are shown in short form like 1.3K.
3. Wall posts: the Posts tab makes one PostCard for each of my posts.
4. About tab: a list of details about me with an icon for each one.
5. Photos tab: I used GridView.builder with 3 photos per row.

**Challenges and how I fixed them**

- The old code that was used in CircleAvatar with backgroundImage, which has no fallback when the picture fails. I changed it to an Image inside ClipOval with errorBuilder, so a broken link shows the first letter instead.
- An empty string is not null, so the old imagePath != null check still tried to load it. I made one check (isEmptyPath) that treats null and empty text the same.
- The TabBarView needed a fixed height inside the scrolling page, so there was a big empty space under the tabs. I used a TabController and show only the selected tab's content, so the page is only as tall as it needs to be.
- The GridView inside a scrolling page gave an error about unbounded height. I fixed it with shrinkWrap and NeverScrollableScrollPhysics so the page does the scrolling.

----------------------------------------------------

## Lab Activity 4: discussion

**How did I make the detail screen and reuse my code?**

I made a DetailScreen that shows one post: the big picture, the name, the date, the post text and the Like, Comment and Share buttons. The notification (CustomInfo) and the post (PostCard) both open the same DetailScreen with Navigator.push and send it the data of the post. So I only wrote the detail page once and two widgets use it.

I also reused my AppImage and UserAvatar widgets inside the DetailScreen and CustomInfo, so asset pictures, network pictures and missing pictures work the same everywhere.

**How did I do the enhancements?**

1. Clickable PostCard: I wrapped the PostCard in an InkWell. Tapping the post opens the DetailScreen, the same as tapping a notification.
2. Notification icon as image: the notification now shows the picture of the user. If there is no picture or it cannot load, it shows the person icon.
3. Number of likes: I changed the DetailScreen to a StatefulWidget. The number of likes is saved in the state, and clicking Like adds 1 and colors the button. Clicking it again takes the like back.

**Challenges and how I fixed them**

- The source code used Image.network and NetworkImage, so my own pictures in the assets folder did not show. I used my AppImage widget, which picks Image.asset or Image.network by itself.
- A StatelessWidget cannot change its number of likes. I changed the DetailScreen to a StatefulWidget and used setState.
- Long notification text pushed the more icon off the screen. I put the text inside Expanded.
- The Like button inside the PostCard still had to work after the card became clickable. Buttons inside the InkWell handle their own taps, so only taps on the rest of the card open the DetailScreen.
