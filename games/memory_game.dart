import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:serenity_steps/models/app_state.dart';

class MemoryGame extends StatefulWidget {
  const MemoryGame({super.key});

  @override
  State<MemoryGame> createState() => _MemoryGameState();
}

class _MemoryGameState extends State<MemoryGame> {
  List<String> cardValues = ['🐶', '🐱', '🐭', '🐹', '🐰', '🦊', '🐻', '🐼'];
  List<bool> cardFlipped = [];
  List<bool> cardMatched = [];
  int? firstCardIndex;
  int moves = 0;
  int pairsFound = 0;

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    cardValues = [...cardValues, ...cardValues]..shuffle();
    cardFlipped = List<bool>.filled(cardValues.length, false);
    cardMatched = List<bool>.filled(cardValues.length, false);
    firstCardIndex = null;
    moves = 0;
    pairsFound = 0;
  }

  void _handleCardTap(int index) {
    if (cardFlipped[index] || cardMatched[index]) return;

    setState(() {
      cardFlipped[index] = true;
      
      if (firstCardIndex == null) {
        firstCardIndex = index;
      } else {
        moves++;
        if (cardValues[firstCardIndex!] == cardValues[index]) {
          cardMatched[firstCardIndex!] = true;
          cardMatched[index] = true;
          pairsFound++;
          
          if (pairsFound == cardValues.length ~/ 2) {
            _showGameComplete();
          }
        } else {
          Future.delayed(const Duration(milliseconds: 800), () {
            setState(() {
              cardFlipped[firstCardIndex!] = false;
              cardFlipped[index] = false;
              firstCardIndex = null;
            });
          });
        }
        firstCardIndex = null;
      }
    });
  }

  void _showGameComplete() {
    final appState = Provider.of<AppState>(context, listen: false);
    appState.incrementGamesPlayed();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Congratulations!'),
        content: Text('You completed the game in $moves moves!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _initializeGame();
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Memory Game'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _initializeGame,
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: cardValues.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => _handleCardTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                color: cardMatched[index] 
                  ? Colors.green.shade100
                  : cardFlipped[index] 
                    ? Colors.white 
                    : Colors.blue.shade400,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Center(
                child: cardFlipped[index] || cardMatched[index]
                  ? Text(
                      cardValues[index],
                      style: const TextStyle(fontSize: 32),
                    )
                  : const Icon(Icons.question_mark, size: 32),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          'Moves: $moves | Pairs: $pairsFound/${cardValues.length ~/ 2}',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}