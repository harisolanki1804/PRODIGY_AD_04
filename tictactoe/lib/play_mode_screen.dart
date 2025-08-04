import 'package:flutter/material.dart';
import 'package:tictactoe/choose_side_screen.dart';

class PlayModeScreen extends StatelessWidget {
  const PlayModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f6f6),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/x-icon.png', width: 100, height: 100),
                SizedBox(width: 10),
                Image.asset('assets/o-icon.png', width: 100, height: 100),
              ],
            ),
            SizedBox(
              height: 50,
            ),
            Text(
              "Choose Your Play Mode",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                fontFamily: "RobotoMono",
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChooseSideScreen(isComp: true)),
                );
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: Size(300, 50),
                  padding: EdgeInsets.symmetric(vertical: 10),
                  elevation: 10,
                  shadowColor: Colors.blueGrey),
              child: Text("With Computer",
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: "RobotoMono",
                    color: Colors.white,
                  )),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChooseSideScreen(isComp: false)),
                );
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  minimumSize: Size(300, 50),
                  padding: EdgeInsets.symmetric(vertical: 10),
                  elevation: 10,
                  shadowColor: Colors.grey),
              child: Text("With Friend",
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: "RobotoMono",
                    color: Colors.black,
                  )),
            )
          ],
        ),
      ),
    );
  }
}
