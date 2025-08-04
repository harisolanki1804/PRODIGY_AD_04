import 'package:flutter/material.dart';
import 'package:tictactoe/game_screen.dart';

class ChooseSideScreen extends StatefulWidget {
  final bool isComp;
  const ChooseSideScreen({super.key, required this.isComp});

  @override
  State<ChooseSideScreen> createState() => _ChooseSideScreenState();
}

class _ChooseSideScreenState extends State<ChooseSideScreen> {
  String selectedSide = 'X';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f6f6),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Pick Your Side",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: "RobotoMono",
                color: Colors.black87,
              ),
            ),
            SizedBox(
              height: 60,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Image.asset(
                      "assets/x-icon.png",
                      width: 150,
                      fit: BoxFit.cover,
                    ),
                    Transform.scale(
                      scale: 1.5,
                      child: Radio(
                        value: "X",
                        groupValue: selectedSide,
                        activeColor: Colors.red,
                        onChanged: (value) {
                          setState(() {
                            selectedSide = value!;
                          });
                        },
                      ),
                    )
                  ],
                ),
                SizedBox(height: 20,),
                Column(
                  children: [
                    Image.asset(
                      "assets/o-icon.png",
                      width: 150,
                      fit: BoxFit.cover,
                    ),
                    Transform.scale(
                      scale: 1.5,
                      child: Radio(
                        value: "0",
                        groupValue: selectedSide,
                        activeColor: Colors.blue,
                        onChanged: (value) {
                          setState(() {
                            selectedSide = value!;
                          });
                        },
                      ),
                    )
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 50,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(200, 50),
                padding: EdgeInsets.symmetric(vertical: 10),
                elevation: 10,
                shadowColor: Colors.grey,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GameScreen(
                      playerSide: selectedSide,
                      isComp: widget.isComp,
                    )
                  )
                );
              },
              child: Text(
                "Start Game",
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: "RobotoMono",
                  color: Colors.black54,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
