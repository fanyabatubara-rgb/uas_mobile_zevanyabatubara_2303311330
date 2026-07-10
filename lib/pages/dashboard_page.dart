import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Column(
              children: [

                Icon(
                  Icons.movie_creation,
                  color: Colors.white,
                  size: 80,
                ),

                SizedBox(height: 15),

                Text(
                  "Selamat Datang",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Aplikasi Movies Flutter\nUAS Pemrograman Aplikasi Mobile",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "Fitur Aplikasi",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          featureCard(
            Icons.movie,
            "Movies",
            "Menampilkan daftar film dari API.",
          ),

          featureCard(
            Icons.history,
            "Riwayat",
            "Menampilkan film yang pernah dipilih.",
          ),

          featureCard(
            Icons.message,
            "Pesan",
            "Menampilkan daftar pesan.",
          ),

          featureCard(
            Icons.person,
            "Profil",
            "Menampilkan identitas mahasiswa.",
          ),
        ],
      ),
    );
  }

  static Widget featureCard(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.blue,
          size: 35,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}