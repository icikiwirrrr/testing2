import 'package:cloudinary_url_gen/cloudinary.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:testing/pages/contentPage/addContentPage.dart';
import 'package:testing/pages/authPage/loginPage.dart';
import 'package:testing/pages/authPage/registrasiPage.dart';
import 'package:testing/pages/authPage/registrasiPageDua.dart';
import 'package:testing/pages/authPage/registrasiPageSatu.dart';
import 'package:testing/pages/authPage/registrasiPageTiga.dart';
import 'package:testing/pages/chatbotPage/chatbotPage.dart';
import 'package:testing/pages/contentPage/detailContentPage.dart';
import 'package:testing/pages/navbar.dart';
import 'package:testing/pages/starterPage/splashPage.dart';
import 'package:testing/pages/starterPage/starterPageSatu.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:testing/providers/authProvider.dart';
import 'package:testing/providers/chatbotProvider.dart';
import 'package:testing/providers/otherProvider.dart';
import 'package:testing/providers/productProvider.dart'; // Tambahkan import
import 'package:cloudinary_flutter/cloudinary_context.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('id_ID', null);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  await dotenv.load(fileName: ".env");
  CloudinaryContext.cloudinary = Cloudinary.fromCloudName(
    cloudName: dotenv.env['CLOUDINARY_CLOUD_NAME'] ?? '',
    apiKey: dotenv.env['CLOUDINARY_API_KEY'] ?? '',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatbotProvider()),
        ChangeNotifierProvider(create: (_) => OtherProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()), 
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: SplashPage(),
          routes: {
            //auth
            StarterPageSatu.routeName: (context) => StarterPageSatu(),
            LoginPage.routeName: (context) => LoginPage(),
            RegistrasiPage.routeName: (context) => RegistrasiPage(),
            RegistrasiPageSatu.routeName: (context) => RegistrasiPageSatu(),
            RegistrasiPageDua.routeName: (context) => RegistrasiPageDua(),
            RegistrasiPageTiga.routeName: (context) => RegistrasiPageTiga(),

            //main
            Navbar.routeName: (context) => Navbar(),
            ChatbotPage.routeName: (context) => ChatbotPage(),

            //content
            CreateContentPage.routeName: (context) => CreateContentPage(),
            DetailContentPage.routeName: (context) => DetailContentPage(),
          },
        );
      },
    );
  }
}