import 'package:flutter/material.dart';
import 'favorite_data.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite")),
      body: ListView.builder(
        itemCount: FavoriteData.favorites.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.favorite, color: Colors.red),
            title: Text(FavoriteData.favorites[index]),
          );
        },
      ),
    );
  }
}
