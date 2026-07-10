import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'history_page.dart';
import 'movies_page.dart';
import 'messages_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int currentIndex = 0;

  // Menyimpan riwayat movie yang diklik
  List<Map<String, dynamic>> historyMovies = [];

  void addHistory(Map<String, dynamic> movie) {
    setState(() {
      historyMovies.insert(0, movie);
    });
  }

  @override
  Widget build(BuildContext context) {

    final List<Widget> pages = [

      const DashboardPage(),

      HistoryPage(
        history: historyMovies,
      ),

      MoviesPage(
        onMovieTap: addHistory,
      ),

      const MessagesPage(),

      const ProfilePage(),

    ];

    return Scaffold(

      appBar: AppBar(
        title: const Text("UAS Mobile Movies"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,

        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.blue,

        unselectedItemColor: Colors.grey,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "Riwayat",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: "Movies",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: "Pesan",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),

        ],
      ),
    );
  }
}