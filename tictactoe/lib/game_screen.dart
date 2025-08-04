import 'package:flutter/material.dart';

class GameScreen extends StatefulWidget {
  final String playerSide;
  final bool isComp;
  const GameScreen({super.key, required this.playerSide, required this.isComp});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<String> board = List.filled(9, '');
  String currentPlayer = 'X';
  String winner = '';
  int playerScore = 0;
  int compScore = 0;
  String playerOneName = 'Player 1';
  String playerTwoName = 'Computer';
  List<int> winningCells = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.playerSide == 'O' && widget.isComp) {
      currentPlayer = 'X';
      compMove();
    }

    if (widget.isComp == false) {
      playerOneName = 'Player 1';
      playerTwoName = 'Player 2';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f6f6),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 45),
            child: Row(
              children: [
                Text(
                  playerOneName,
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: "RobotoMono",
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 30),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.shade400,
                          blurRadius: 30,
                          offset: Offset(0, 3)),
                    ],
                  ),
                  child: Text(
                    '$playerScore - $compScore',
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: "RobotoMono",
                      color: Colors.black87,
                    ),
                  ),
                ),
                Text(
                  playerTwoName,
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: "RobotoMono",
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 20),
          Card(
            color: Colors.white,
            elevation: 5,
            margin: EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                itemCount: 9,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => makeMove(index),
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border(
                        bottom: index < 6
                            ? BorderSide(color: Colors.red, width: 2)
                            : BorderSide.none,
                        right: index < 9 && index % 3 != 2
                            ? BorderSide(color: Colors.blue, width: 2)
                            : BorderSide.none,
                      )),
                      child: Center(
                        child: board[index] == ""
                            ? SizedBox.shrink()
                            : Image.asset(
                                board[index] == "X"
                                    ? "assets/x-icon.png"
                                    : "assets/o-icon.png",
                                width: 80,
                              ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            winner,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              fontFamily: "RobotoMono",
              color: Colors.red,
            ),
          ),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              minimumSize: Size(200, 50),
              padding: EdgeInsets.symmetric(vertical: 10),
              elevation: 10,
              shadowColor: Colors.blueGrey,
            ),
            onPressed: resetBoard,
            child: Text(
              "Restart Game",
              style: TextStyle(
                fontSize: 20,
                fontFamily: "RobotoMono",
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }

  void compMove() {
    String opponent = widget.playerSide;

    for (int i = 0; i < 9; i++) {
      if (board[i] == '') {
        board[i] = currentPlayer;
        if (checkWinner(currentPlayer) != null) {
          setState(() {
            winner = "$currentPlayer Wins!";
            compScore++;
            winningCells = checkWinner(currentPlayer)!;
          });
          return;
        }
        board[i] = '';
      }
    }

    for (int i = 0; i < 9; i++) {
      if (board[i] == '') {
        board[i] = opponent;
        if (checkWinner(opponent) != null) {
          setState(() {
            board[i] = currentPlayer;
            currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
          });
          return;
        }
        board[i] = '';
      }
    }

    List<int> available = [];
    for (int i = 0; i < 9; i++) {
      if (board[i] == '') available.add(i);
    }

    if (available.isNotEmpty) {
      available.shuffle();
      int move = available.first;
      setState(() {
        board[move] = currentPlayer;

        List<int>? win = checkWinner(currentPlayer);
        if (win != null) {
          winner = "$currentPlayer Wins!";
          compScore++;
          winningCells = win;
        } else if (!board.contains("")) {
          winner = "It's a Draw!";
        } else {
          currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
        }
      });
    }
  }

  List<int>? checkWinner(String player) {
    List<List<int>> winningPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6]
    ];

    for (var pattern in winningPatterns) {
      if (board[pattern[0]] == player &&
          board[pattern[1]] == player &&
          board[pattern[2]] == player) {
        return pattern;
      }
    }
    return null;
  }

  void makeMove(int index) {
    if (board[index] == '' && winner == '') {
      setState(() {
        board[index] = currentPlayer;

        List<int>? win = checkWinner(currentPlayer);
        if (win != null) {
          winner = "$currentPlayer Wins!";
          winningCells = win;
          if (currentPlayer == widget.playerSide) {
            playerScore++;
          } else {
            compScore++;
          }
          return;
        }
        if (!board.contains('')) {
          winner = "It's a Draw!";
          return;
        }

        currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
        if (widget.isComp && currentPlayer != widget.playerSide) {
          Future.delayed(Duration(milliseconds: 300), () {
            compMove();
          });
        }
      });
    }
  }

  void resetBoard() {
    setState(() {
      board = List.filled(9, '');
      winningCells.clear();
      winner = '';
      currentPlayer = 'X';
      if (widget.playerSide == 'O' && widget.isComp) {
        compMove();
      }
    });
  }
}
