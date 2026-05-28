import 'package:flutter/material.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Daftar Lagu", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Tetap 2 kolom
          childAspectRatio:
              0.8, // Menambah tinggi agar tidak terlalu kurus [cite: 17]
          crossAxisSpacing: 20, // Jarak antar kolom lebih lega
          mainAxisSpacing: 20, // Jarak antar baris lebih lega
        ),
        itemCount: 10,
        itemBuilder: (ctx, i) => GestureDetector(
          onTap: () => Navigator.push(
            ctx,
            MaterialPageRoute(builder: (_) => const MovieDetailScreen()),
          ),
          child: Column(
            children: [
              // Cover Album Foto
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://picsum.photos/400/400',
                      ), // Gambar album [cite: 17]
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Keterangan
              Text(
                "Lagu ${i + 1}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              // Tombol Play
              IconButton(
                icon: const Icon(
                  Icons.play_circle_fill,
                  color: Colors.green,
                  size: 40,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
