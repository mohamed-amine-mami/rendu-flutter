import 'package:flutter/material.dart';
import 'package:workshop_4sim2_2526/entities/game.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  static const String _description =
      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla est nisl, sollicitudin ac sodales eget, lacinia ut libero.";

  static final List<Game> _games = [
    Game("Devil May Cry 5", _description, "assets/images/dmc5.jpg", 200, 2000),
    Game("Resident Evil VIII", _description, "assets/images/re8.jpg", 200, 1800),
    Game("Need For Speed Heat", _description, "assets/images/nfs.jpg", 150, 1200),
    Game("Red Dead Redemption 2", _description, "assets/images/rdr2.jpg", 180, 900),
    Game("FIFA 22", _description, "assets/images/fifa.jpg", 120, 3000),
    Game("Minecraft", _description, "assets/images/minecraft.jpg", 100, 5000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ma bibliothèque"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: _games.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final game = _games[index];
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Image.asset(
                      game.image,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      game.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

