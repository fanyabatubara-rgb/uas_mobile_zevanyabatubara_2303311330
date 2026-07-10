import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  final List<Map<String, dynamic>> history;

  const HistoryPage({
    super.key,
    required this.history,
  });

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) {
      return const Center(
        child: Text(
          "Belum ada riwayat movie.",
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      itemCount: history.length,
      itemBuilder: (context, index) {
        final movie = history[index];

        return Card(
          margin: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),
          elevation: 3,
          child: ListTile(
            leading: const Icon(
              Icons.movie,
              color: Colors.blue,
            ),
            title: Text(
              movie['title'] ?? 'Tidak ada judul',
            ),
            subtitle: Text(
              movie['year']?.toString() ?? '-',
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 18,
            ),
          ),
        );
      },
    );
  }
}