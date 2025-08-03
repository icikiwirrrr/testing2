import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:testing/config.dart';
import 'package:testing/pages/contentPage/listContentPage.dart';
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
  var index = 0;

  Future<bool> _onWillPop() async {
    if (_currentIndex != 0) {
      setState(() {
        _currentIndex == 0;
      });
    } else {
      if (index == 0) {
        Fluttertoast.showToast(
          msg: "Tekan sekali lagi untuk keluar",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: Color(0xFF828282).withOpacity(0.8),
          textColor: Colors.white,
          fontSize: 16.0,
          fontAsset: 'assets/fonts/Montserrat-Medium.ttf',
        );
        index++;

        Future.delayed(const Duration(seconds: 5), () {
          index = 0;
        });

        return false;
      } else {
        SystemNavigator.pop();
        return true;
      }
    }
    return true;
  }

  final List<Widget> _pages = [
    HomePage(),
    EcommercePage(),
    ListContentPage(),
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
      child:  WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        // extendBody penting untuk membuat navbar float
        extendBody: true,
        body: Stack(
          children: [
            // Pages content
            IndexedStack(index: _currentIndex, children: _pages),
            // Floating navbar overlay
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
              bottomMargin: 30.h,
            ),
          ],
        ),
      ),
    );
  }
}