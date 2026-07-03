//Dependencies
import 'package:basic_flutter/pages/login_page.dart';
import 'package:basic_flutter/pages/onboarding_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
//Pages
import 'package:basic_flutter/pages/avatar_detail.dart';
import 'package:basic_flutter/pages/detail_mahasiswa.dart';
import 'package:basic_flutter/pages/form_page.dart';
import 'package:basic_flutter/pages/grid_products.dart';
import 'package:basic_flutter/pages/interaksi_page.dart';
import 'package:basic_flutter/pages/list_mahasiswa.dart';
import 'package:basic_flutter/pages/main_page.dart';
//Material
import 'package:flutter/material.dart';

//SharedPref
late SharedPreferences sharedPrefs;
void main() async {
  //karena ngebuat main() jadi async
  WidgetsFlutterBinding.ensureInitialized();

  //init sharedPreference
  sharedPrefs = await SharedPreferences.getInstance();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    bool isFirstLaunched = sharedPrefs.getBool('is_first_launch') ?? true;

    bool isLoggedIn = sharedPrefs.getBool('isLoggedIn') ?? false;

    String initialRoute;

    if (isFirstLaunched) {
      initialRoute = '/onboard';
    } else if (!isLoggedIn) {
      initialRoute = '/login';
    } else {
      initialRoute = '/home';
    }
    return MaterialApp(
      title: 'Basic Flutter',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.indigoAccent)),
      debugShowCheckedModeBanner: false,

      //Router
      initialRoute: initialRoute,

      routes: {
        '/mahasiswa': (context) => const ListMahasiswaPage(),
        '/detail-mahasiswa': (context) => const DetailMahasiswaPage(),
        '/products': (context) => const ProductPage(),
        '/avatar': (context) => const AvatarPage(),
        '/form': (context) => const FormPage(),
        '/home': (context) => const MainPage(),
        '/interaksi': (context) => const InteraksiPage(),
        '/onboard': (context) => const OnboardingPage(),
        '/login': (context) => const LoginPage(),
      },
    );
  }
}
