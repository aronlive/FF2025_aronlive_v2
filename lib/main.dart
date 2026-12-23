
import 'package:flutter/material.dart';

void main() {
  runApp(const FF2025());
}

class FF2025 extends StatelessWidget {
  const FF2025({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const Lobby(),
    );
  }
}

class Lobby extends StatelessWidget {
  const Lobby({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF101020),
              Color(0xFF8B321C),
              Color(0xFF080808),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 35),
              const Text(
                'FF2025',
                style: TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.w900,
                  color: Colors.orange,
                ),
              ),
              const Text(
                'ARONLIVE',
                style: TextStyle(
                  fontSize: 22,
                  letterSpacing: 7,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.person,
                size: 160,
                color: Colors.white,
              ),
              const Text(
                'LOBBY PRINCIPAL',
                style: TextStyle(fontSize: 22),
              ),
              const Spacer(),
              for (final item in [
                'JUGAR',
                'PERSONAJES',
                'COLECCIÓN DE SKINS',
                'MASCOTAS',
                'ARMAS',
                'AJUSTES',
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 5,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                      ),
                      onPressed: () {},
                      child: Text(item),
                    ),
                  ),
                ),
              const SizedBox(height: 20),
              const Text('FF2025 ARONLIVE - V2'),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
