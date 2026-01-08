import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:serenity_steps/models/app_state.dart';

class WordSearchGame extends StatefulWidget {
  const WordSearchGame({super.key});

  @override
  State<WordSearchGame> createState() => _WordSearchGameState();
}

class _WordSearchGameState extends State<WordSearchGame> {
  List<List<String>> grid = [];
  List<String> words = ['FLUTTER', 'DART', 'MOBILE', 'APP', 'GAME'];
  List<String> foundWords = [];
  List<List<bool>> highlighted = [];
  int score = 0;

  @override
  void initState() {
    super.initState();
    _generatePuzzle();
  }

  void _generatePuzzle() {
    final size = 10;
    grid = List.generate(size, (_) => List.filled(size, ''));
    highlighted = List.generate(size, (_) => List.filled(size, false));
    
    // Place words first
    for (final word in words) {
      _placeWord(word);
    }

    // Fill remaining cells with random letters
    final letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    final random = DateTime.now().millisecond;
    for (int i = 0; i < size; i++) {
      for (int j = 0; j < size; j++) {
        if (grid[i][j].isEmpty) {
          grid[i][j] = letters[(random + i + j) % letters.length];
        }
      }
    }

    setState(() {
      foundWords = [];
      score = 0;
    });
  }

  void _placeWord(String word) {
    final size = grid.length;
    final directions = [
      [1, 0],   // Horizontal
      [0, 1],   // Vertical
      [1, 1],   // Diagonal down-right
    ];

    directionLoop:
    for (final dir in directions) {
      final dx = dir[0];
      final dy = dir[1];
      final maxX = size - (word.length - 1) * dx;
      final maxY = size - (word.length - 1) * dy;
      
      if (maxX <= 0 || maxY <= 0) continue;

      final x = DateTime.now().millisecond % maxX;
      final y = DateTime.now().millisecond % maxY;
      
      // Check if word fits
      for (int i = 0; i < word.length; i++) {
        final nx = x + i * dx;
        final ny = y + i * dy;
        if (grid[nx][ny].isNotEmpty && grid[nx][ny] != word[i]) {
          continue directionLoop;
        }
      }
      
      // Place the word
      for (int i = 0; i < word.length; i++) {
        final nx = x + i * dx;
        final ny = y + i * dy;
        grid[nx][ny] = word[i];
      }
      break; // Successfully placed the word
    }
  }

  void _checkWord() {
    final selected = <List<int>>[];
    for (int i = 0; i < 10; i++) {
      for (int j = 0; j < 10; j++) {
        if (highlighted[i][j]) {
          selected.add([i, j]);
        }
      }
    }

    if (selected.length < 2) return;

    final word = selected.map((cell) => grid[cell[0]][cell[1]]).join();
    
    if (words.contains(word) && !foundWords.contains(word)) {
      setState(() {
        foundWords.add(word);
        score += word.length * 10;
        
        for (final cell in selected) {
          highlighted[cell[0]][cell[1]] = true;
        }
        
        if (foundWords.length == words.length) {
          _showVictory();
        }
      });
    }
  }

  void _showVictory() {
    final appState = Provider.of<AppState>(context, listen: false);
    appState.incrementGamesPlayed();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Congratulations!'),
        content: Text('You found all words! Score: $score'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _generatePuzzle();
            },
            child: const Text('New Puzzle'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Word Search'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _generatePuzzle,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Score: $score',
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  children: words.map((word) {
                    return Chip(
                      label: Text(word),
                      backgroundColor: foundWords.contains(word)
                          ? Colors.green.shade100
                          : Colors.grey.shade200,
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 10,
                  childAspectRatio: 1,
                  mainAxisSpacing: 2,
                  crossAxisSpacing: 2,
                ),
                itemCount: 100,
                itemBuilder: (context, index) {
                  final row = index ~/ 10;
                  final col = index % 10;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        highlighted[row][col] = !highlighted[row][col];
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: highlighted[row][col]
                            ? Colors.yellow.shade100
                            : Colors.white,
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Center(
                        child: Text(
                          grid[row][col],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: _checkWord,
              child: const Text('Check Selection'),
            ),
          ),
        ],
      ),
    );
  }
}