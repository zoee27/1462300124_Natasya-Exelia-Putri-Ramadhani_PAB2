import 'package:flutter/material.dart';
import 'favorite_data.dart';

class DetailPage extends StatefulWidget {
  final String title;

  const DetailPage({super.key, required this.title});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail"),

        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () {
              setState(() {
                if (FavoriteData.favorites.contains(widget.title)) {
                  FavoriteData.favorites.remove(widget.title);
                  isFavorite = false;
                } else {
                  FavoriteData.favorites.add(widget.title);
                  isFavorite = true;
                }
              });
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Image.asset("assets/images/kota.jpg"),

            const SizedBox(height: 20),

            Text(widget.title, style: const TextStyle(fontSize: 22)),

            const Text("NASA"),

            const SizedBox(height: 10),

            const Text("Summary article goes here..."),
          ],
        ),
      ),
    );
  }
}
