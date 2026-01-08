import 'package:flutter/material.dart';

import 'games/memory_game.dart';
import 'games/sudoku_game.dart';
import 'games/tictactoe_game.dart';
import 'games/word_search.dart';

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5F4),
      appBar: AppBar(
        title: const Text('Relaxing Games'),
        backgroundColor: const Color(0xFFE8F5F4),
        foregroundColor: const Color(0xFF0F4C4C),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(24),
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.9,
        children: const [
          _GameCard(
            title: "Sudoku",
            icon: Icons.grid_on,
            color: Color(0xFF4CAF50),
            gameWidget: SudokuGame(),
          ),
          _GameCard(
            title: "Word Search",
            icon: Icons.search,
            color: Color(0xFF2196F3),
            gameWidget: WordSearchGame(),
          ),
          _GameCard(
            title: "Tic-Tac-Toe",
            icon: Icons.close,
            color: Color(0xFFFF9800),
            gameWidget: TicTacToeGame(),
          ),
          _GameCard(
            title: "Memory",
            icon: Icons.memory,
            color: Color(0xFF9C27B0),
            gameWidget: MemoryGame(),
          ),
        ],
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Widget gameWidget;

  const _GameCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.gameWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => gameWidget),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 36,
                color: color,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Play Now",
              style: TextStyle(
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}