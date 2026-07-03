import 'package:basic_flutter/pages/dummy_page.dart';
import 'package:flutter/material.dart';
import 'package:basic_flutter/main.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentPosition = 0;

  final List<Widget> _pages = [DummyPage(), DummyPage()];

  Drawer get simpleDrawer => Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(child: Text("Menu Utama")),
        ListTile(
          leading: Icon(Icons.home),
          title: Text('Menu 1'),
          onTap: () {
            /** use navigation */
          },
        ),
        ListTile(
          leading: Icon(Icons.access_alarm),
          title: Text('Menu 2'),
          onTap: () {
            /** use navigation */
          },
        ),
      ],
    ),
  );

  Drawer get accountDrawer => Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        UserAccountsDrawerHeader(
          accountName: Text(
            'Nama User',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          accountEmail: Text('Email User'),
          currentAccountPicture: CircleAvatar(
            backgroundImage: NetworkImage('https://example.com/foto.jpg'),
          ),
        ),
        ListTile(
          leading: Icon(Icons.home),
          title: Text('Belajar TabBar + TabView'),
          onTap: () {
            /** use navigation */
            Navigator.pop(context);
            Navigator.pushNamed(context, '/email-list');
          },
        ),
        ListTile(
          leading: Icon(Icons.access_alarm),
          title: Text('Belajar AppBar'),
          onTap: () {
            /** use navigation */
            Navigator.pop(context);
            Navigator.pushNamed(context, '/app-bar');
          },
        ),
      ],
    ),
  );

  void _onTabTapped(int index) {
    setState(() {
      currentPosition = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Aplikasi')),
      body: _pages[currentPosition],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentPosition,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Icon(Icons.people), Text("List Of Menu")],
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.people),
              title: Text("Mahasiswa"),
              onTap: () {
                Navigator.pushNamed(context, "/mahasiswa");
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart_outlined),
              title: Text("Product"),
              onTap: () {
                Navigator.pushNamed(context, "/products");
              },
            ),
            ListTile(
              leading: Icon(Icons.format_align_center_outlined),
              title: Text("Form Page"),
              onTap: () {
                Navigator.pushNamed(context, "/form");
              },
            ),
            ListTile(
              leading: Icon(Icons.integration_instructions_sharp),
              title: Text("Interaksi Page"),
              onTap: () {
                Navigator.pushNamed(context, "/interaksi");
              },
            ),
            ListTile(
              leading: Icon(Icons.integration_instructions_sharp),
              title: Text("Login Page"),
              onTap: () {
                Navigator.pushNamed(context, "/login");
              },
            ),
            ListTile(
              leading: Icon(Icons.watch_later_outlined),
              title: Text("Onboard Test"),
              onTap: () {
                Navigator.pushNamed(context, "/onboard");
              },
            ),
            ListTile(
              leading: Icon(Icons.watch_later_outlined),
              title: Text("First Launch Reset Button"),
              onTap: () async {
                await sharedPrefs.setBool('is_first_launch', true);
              },
            ),
            ListTile(
              leading: Icon(Icons.watch_later_outlined),
              title: Text("Log Out Button"),
              onTap: () async {
                await sharedPrefs.setBool('is_login', true);
              },
            ),
          ],
        ),
      ),
    );
  }
}
