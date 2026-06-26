import 'package:basic_flutter/pages/avatar_detail.dart';
import 'package:basic_flutter/pages/detail_mahasiswa.dart';
import 'package:basic_flutter/pages/form_page.dart';
import 'package:basic_flutter/pages/grid_products.dart';
import 'package:basic_flutter/pages/interaksi_page.dart';
import 'package:basic_flutter/pages/list_mahasiswa.dart';
import 'package:basic_flutter/pages/main_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Basic Flutter',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.indigoAccent)),
      debugShowCheckedModeBanner: false,

      //Router
      initialRoute: '/home',

      routes: {
        '/': (context) => const HomePage(title: 'Basic Flutter'),
        '/mahasiswa': (context) => const ListMahasiswaPage(),
        '/detail-mahasiswa': (context) => const DetailMahasiswaPage(),
        '/products': (context) => const ProductPage(),
        '/avatar': (context) => const AvatarPage(),
        '/form': (context) => const FormPage(),
        '/home': (context) => const MainPage(),
        '/interaksi': (context) => const InteraksiPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        title: Text(
          title,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/mahasiswa');
              },
              child: const Text('List Mahasiswa'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/products');
              },
              child: const Text('List Product'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/form');
              },
              child: const Text('Form Page'),
            ),
          ],
        ),
      ),
    );
  }
}
