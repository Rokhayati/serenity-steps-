import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:serenity_steps/models/app_state.dart';

class TicTacToeGame extends StatefulWidget {
  const TicTacToeGame({super.key});

  @override
  State<TicTacToeGame> createState() => _TicTacToeGameState();
}

class _TicTacToeGameState extends State<TicTacToeGame> {
  List<List<String>> board = List.generate(3, (_) => List.filled(3, ''));
  String currentPlayer = 'X';
  int xWins = 0;
  int oWins = 0;
  int draws = 0;
  bool gameOver = false;

  void _resetGame() {
    setState(() {
      board = List.generate(3, (_) => List.filled(3, ''));
      currentPlayer = 'X';
      gameOver = false;
    });
  }

  void _makeMove(int row, int col) {
    if (board[row][col].isNotEmpty || gameOver) return;

    setState(() {
      board[row][col] = currentPlayer;
      
      if (_checkWinner(row, col)) {
        gameOver = true;
        if (currentPlayer == 'X') {
          xWins++;
        } else {
          oWins++;
        }
        _showWinnerDialog(currentPlayer);
      } else if (_isBoardFull()) {
        gameOver = true;
        draws++;
        _showDrawDialog();
      } else {
        currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
      }
    });
  }

  bool _checkWinner(int row, int col) {
    if (board[row][0] == currentPlayer &&
        board[row][1] == currentPlayer &&
        board[row][2] == currentPlayer) {
      return true;
    }

    if (board[0][col] == currentPlayer &&
        board[1][col] == currentPlayer &&
        board[2][col] == currentPlayer) {
      return true;
    }

    if (row == col &&
        board[0][0] == currentPlayer &&
        board[1][1] == currentPlayer &&
        board[2][2] == currentPlayer) {
      return true;
    }

    if (row + col == 2 &&
        board[0][2] == currentPlayer &&
        board[1][1] == currentPlayer &&
        board[2][0] == currentPlayer) {
      return true;
    }

    return false;
  }

  bool _isBoardFull() {
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (board[i][j].isEmpty) {
          return false;
        }
      }
    }
    return true;
  }

  void _showWinnerDialog(String winner) {
    final appState = Provider.of<AppState>(context, listen: false);
    appState.incrementGamesPlayed();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Player $winner wins!'),
        content: Text('Score - X: $xWins | O: $oWins | Draws: $draws'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _resetGame();
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  void _showDrawDialog() {
    final appState = Provider.of<AppState>(context, listen: false);
    appState.incrementGamesPlayed();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Game Draw!'),
        content: Text('Score - X: $xWins | O: $oWins | Draws: $draws'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _resetGame();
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
        title: const Text('Tic Tac Toe'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetGame,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Current Player: $currentPlayer',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Column(
                children: List.generate(
                  3,
                  (row) => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                      (col) => GestureDetector(
                        onTap: () => _makeMove(row, col),
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                          ),
                          child: Center(
                            child: Text(
                              board[row][col],
                              style: const TextStyle(fontSize: 40),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Score - X: $xWins | O: $oWins | Draws: $draws',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}