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
  int index = 0; // Changed from var to int for clarity

  Future<bool> _onWillPop() async {
    if (_currentIndex != 0) {
      setState(() {
        _currentIndex = 0; // Fixed: was using == instead of =
      });
      return false; // Don't exit the app, just navigate to home
    } else {
      if (index == 0) {
        Fluttertoast.showToast(
          msg: "Tekan sekali lagi untuk keluar",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: const Color(0xFF828282).withOpacity(0.8), // Added const
          textColor: Colors.white,
          fontSize: 16.0,
          // fontAsset: 'assets/fonts/Montserrat-Medium.ttf', // Removed - use fontFamily instead if needed
        );
        index++;

        Future.delayed(const Duration(seconds: 5), () {
          if (mounted) { // Check if widget is still mounted
            setState(() {
              index = 0;
            });
          }
        });

        return false;
      } else {
        SystemNavigator.pop();
        return true;
      }
    }
  }

  final List<Widget> _pages = [
    const HomePage(), // Added const for better performance
    const EcommercePage(),
    const ListContentPage(),
    const ListCommunityPage(),
    const ProfilePage(),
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
      child: PopScope( // Changed from deprecated WillPopScope to PopScope
        canPop: false,
        onPopInvoked: (didPop) async {
          if (!didPop) {
            final shouldPop = await _onWillPop();
            if (shouldPop && context.mounted) {
              SystemNavigator.pop();
            }
          }
        },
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
                activeColor: const Color(0xFF007B29), // Added const
                backgroundColor: Colors.white,
                bottomMargin: 30.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}