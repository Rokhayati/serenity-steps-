import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:serenity_steps/models/app_state.dart';

class SudokuGame extends StatefulWidget {
  const SudokuGame({super.key});

  @override
  State<SudokuGame> createState() => _SudokuGameState();
}

class _SudokuGameState extends State<SudokuGame> {
  List<List<int>> board = List.generate(9, (_) => List.filled(9, 0));
  List<List<bool>> fixedNumbers = List.generate(9, (_) => List.filled(9, false));
  int selectedNumber = 0;
  int? selectedRow;
  int? selectedCol;
  int mistakes = 0;

  @override
  void initState() {
    super.initState();
    _generatePuzzle();
  }

  void _generatePuzzle() {
    final puzzle = [
      [5, 3, 0, 0, 7, 0, 0, 0, 0],
      [6, 0, 0, 1, 9, 5, 0, 0, 0],
      [0, 9, 8, 0, 0, 0, 0, 6, 0],
      [8, 0, 0, 0, 6, 0, 0, 0, 3],
      [4, 0, 0, 8, 0, 3, 0, 0, 1],
      [7, 0, 0, 0, 2, 0, 0, 0, 6],
      [0, 6, 0, 0, 0, 0, 2, 8, 0],
      [0, 0, 0, 4, 1, 9, 0, 0, 5],
      [0, 0, 0, 0, 8, 0, 0, 7, 9],
    ];

    setState(() {
      for (int i = 0; i < 9; i++) {
        for (int j = 0; j < 9; j++) {
          board[i][j] = puzzle[i][j];
          fixedNumbers[i][j] = puzzle[i][j] != 0;
        }
      }
      selectedNumber = 0;
      selectedRow = null;
      selectedCol = null;
      mistakes = 0;
    });
  }

  void _selectCell(int row, int col) {
    if (fixedNumbers[row][col]) return;

    setState(() {
      selectedRow = row;
      selectedCol = col;
    });
  }

  void _placeNumber(int number) {
    if (selectedRow == null || selectedCol == null) return;
    if (fixedNumbers[selectedRow!][selectedCol!]) return;

    setState(() {
      board[selectedRow!][selectedCol!] = number;
      selectedNumber = number;
      
      if (!_isValidPlacement(selectedRow!, selectedCol!)) {
        mistakes++;
        if (mistakes >= 3) {
          _showGameOver();
        }
      } else if (_isPuzzleComplete()) {
        _showVictory();
      }
    });
  }

  bool _isValidPlacement(int row, int col) {
    final number = board[row][col];
    if (number == 0) return true;

    for (int i = 0; i < 9; i++) {
      if (i != col && board[row][i] == number) return false;
    }

    for (int i = 0; i < 9; i++) {
      if (i != row && board[i][col] == number) return false;
    }

    final boxRow = (row ~/ 3) * 3;
    final boxCol = (col ~/ 3) * 3;
    for (int i = boxRow; i < boxRow + 3; i++) {
      for (int j = boxCol; j < boxCol + 3; j++) {
        if (i != row && j != col && board[i][j] == number) return false;
      }
    }

    return true;
  }

  bool _isPuzzleComplete() {
    for (int i = 0; i < 9; i++) {
      for (int j = 0; j < 9; j++) {
        if (board[i][j] == 0 || !_isValidPlacement(i, j)) {
          return false;
        }
      }
    }
    return true;
  }

  void _showVictory() {
    final appState = Provider.of<AppState>(context, listen: false);
    appState.incrementGamesPlayed();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Puzzle Complete!'),
        content: const Text('Congratulations! You solved the Sudoku puzzle.'),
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

  void _showGameOver() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Game Over'),
        content: const Text('Too many mistakes! Try again.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _generatePuzzle();
            },
            child: const Text('Restart'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sudoku'),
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
            child: Text(
              'Mistakes: $mistakes/3',
              style: TextStyle(
                fontSize: 18,
                color: mistakes >= 2 ? Colors.red : Colors.black,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 9,
                  childAspectRatio: 1,
                  mainAxisSpacing: 1,
                  crossAxisSpacing: 1,
                ),
                itemCount: 81,
                itemBuilder: (context, index) {
                  final row = index ~/ 9;
                  final col = index % 9;
                  final isSelected = row == selectedRow && col == selectedCol;
                  final isFixed = fixedNumbers[row][col];
                  final hasError = board[row][col] != 0 && !_isValidPlacement(row, col);

                  return GestureDetector(
                    onTap: () => _selectCell(row, col),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.blue.shade100
                            : (row ~/ 3 + col ~/ 3) % 2 == 0
                                ? Colors.grey.shade200
                                : Colors.white,
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Center(
                        child: Text(
                          board[row][col] == 0 ? '' : board[row][col].toString(),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: isFixed ? Colors.black : Colors.blue,
                            backgroundColor: hasError ? Colors.red.shade100 : null,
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                9,
                (index) => GestureDetector(
                  onTap: () => _placeNumber(index + 1),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: selectedNumber == index + 1
                          ? Colors.blue.shade400
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        (index + 1).toString(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}