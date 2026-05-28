import 'package:flutter/material.dart';
import 'main_navigator.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: PraktikumScreen()),
);

class PraktikumScreen extends StatelessWidget {
  const PraktikumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to PRAKTIKUM PAB 2026',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            Container(
              height: 200,
              width: 150,
              decoration: BoxDecoration(border: Border.all(width: 2)),
              child: Image.network(
                'https://picsum.photos/300/400',
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Mohamad Aldi Putra Firmansyah',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MainNavigator()),
              ),
              child: const Text('Masuk'),
            ),
          ],
        ),
      ),
    );
  }
}
