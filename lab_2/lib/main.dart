import 'package:flutter/material.dart';

void main() {
  runApp(const MiCardApp());
}

class MiCardApp extends StatelessWidget {
  const MiCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.teal,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/avatar.jpg'),
              ),
              const SizedBox(height: 15),
              const Text(
                'Lê Thị Kim Oanh',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Text(
                'FLUTTER DEVELOPER',
                style: TextStyle(
                  fontSize: 16,
                  letterSpacing: 2,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(
                height: 20,
                width: 150,
                child: Divider(color: Colors.white),
              ),
              Card(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 25),
                child: const ListTile(
                  leading: Icon(Icons.phone, color: Colors.teal),
                  title: Text(
                    '+84 123 456 789',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              Card(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 25),
                child: const ListTile(
                  leading: Icon(Icons.email, color: Colors.teal),
                  title: Text(
                    'oanhltk.22it@vku.udn.vn',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
