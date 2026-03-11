import 'package:flutter/material.dart';
import 'package:lat_kuis/models/animal_model.dart';
import 'package:lat_kuis/widget/card_animal.dart'; // Import CardAnimal (BARU)

class CardList extends StatelessWidget {
  final List<Animal> animals; // GANTI: Game → Animal
  final Function(String) isFavorited; // GANTI: int → String
  final Function(String) onFavoriteTab; // GANTI: int → String

  const CardList({
    super.key,
    required this.animals, // GANTI: games → animals
    required this.onFavoriteTab,
    required this.isFavorited,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      physics: const BouncingScrollPhysics(),
      itemCount: animals.length, // GANTI: games.length
      itemBuilder: (context, index) {
        return CardAnimal(
          // PASTIKAN: CardAnimal bukan CardGame
          animal: animals[index], // PASTIKAN: parameter 'animal' bukan 'game'
          onFavoriteTab: onFavoriteTab,
          isFavorited: isFavorited,
        );
      },
    );
  }
}
