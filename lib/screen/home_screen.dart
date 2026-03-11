import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lat_kuis/data/animals_data.dart';
import 'package:lat_kuis/models/animal_model.dart';
import 'package:lat_kuis/screen/login_screen.dart';
import 'package:lat_kuis/widget/card_list.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Animal> _animals = [];
  List<Animal> _filteredAnimals = [];
  List<String> _favoritedAnimalNames = [];

  @override
  void initState() {
    super.initState();
    _animals = dummyAnimals;
    _filteredAnimals = dummyAnimals;
  }

  void _filterGame(String value) {
    final results = _animals.where((animal) {
      return animal.name.toLowerCase().contains(value.toLowerCase());
    }).toList();

    setState(() {
      _filteredAnimals = results;
    });
  }

  void _toggleFavorite(String name) {
    setState(() {
      if (_favoritedAnimalNames.contains(name)) {
        _favoritedAnimalNames.remove(name);
      } else {
        _favoritedAnimalNames.add(name);
      }
    });
  }

  bool _isFavorited(String name) {
    return _favoritedAnimalNames.contains(name);
  }

  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF6C63FF),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF6C63FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Selamat Datang ${widget.username}",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              onChanged: _filterGame,
              decoration: const InputDecoration(
                hintText: "Cari hewan...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: CardList(
                animals: _filteredAnimals,
                onFavoriteTab: _toggleFavorite,
                isFavorited: _isFavorited,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
