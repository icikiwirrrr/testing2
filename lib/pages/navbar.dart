import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:testing/config.dart';
import 'package:testing/pages/articlePage/listArticlePage.dart';
import 'package:testing/pages/communityPage/listCommunityPage.dart';
import 'package:testing/pages/ecommercePage/ecommercePage.dart';
import 'package:testing/pages/homePage/homePage.dart';
import 'package:testing/pages/profilePage/profilePage.dart';
import 'package:testing/widgets/roundedNavbar.dart';

class Navbar extends StatefulWidget {
  static const routeName = '/navbar';

  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    EcommercePage(),
    ListArticlePage(),
    ListCommunityPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments != null && arguments is int) {
      setState(() {
        _currentIndex = arguments.clamp(0, _pages.length - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white, // Putih untuk kontras
        statusBarIconBrightness: Brightness.dark, // Ikon gelap untuk Android
        statusBarBrightness: Brightness.light, // Ikon gelap untuk iOS
        systemStatusBarContrastEnforced: false,
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        extendBody: true,
        body: Stack(
          children: [
            IndexedStack(index: _currentIndex, children: _pages),
            FloatingNavBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              items: NavBarConfig.mainNavItems,
              activeColor: Color(0xFF007B29),
              backgroundColor: Colors.white,
              bottomMargin: 16.h,
            ),
          ],
        ),
      ),
    );
  }
}