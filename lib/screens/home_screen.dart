import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kim_mobprog/constants.dart';
import 'package:kim_mobprog/data/profile.dart';
import 'package:kim_mobprog/screens/newsfeed_screen.dart';
import 'package:kim_mobprog/screens/notification_screen.dart';
import 'package:kim_mobprog/screens/profile_screen.dart';
import 'package:kim_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  // Enhancement 2: one AppBar title for each page, in the same order as the pages.
  // Lab 3 Enhancement 1: the Profile page shows my name.
  final List<String> _titles = const [appName, 'Notifications', profileName];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isHome = _selectedIndex == 0;

    return Scaffold(
      backgroundColor: fbTextColorWhite,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: fbLightPrimary,
        elevation: 2,
        title: CustomText(
          text: _titles[_selectedIndex],
          fontSize: ScreenUtil().setSp(isHome ? 25 : 22),
          color: isHome ? fbPrimary : fbDarkPrimary,
          fontFamily: isHome ? 'Klavika' : 'Frutiger',
          fontWeight: FontWeight(700),
        ),
      ),
      body: PageView(
        controller: _pageController,
        children: const <Widget>[
          NewsfeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      // Enhancement 3: more BottomNavigationBarItems (Profile)
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: _onTappedBar,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: fbPrimary,
        unselectedItemColor: fbSecondary,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}
