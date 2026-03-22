import 'package:flutter/material.dart';

class Congratulations extends StatelessWidget {
  const Congratulations({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "tebrikler siz harika bir test çözücüsünüz",
              style: TextStyle(color: Colors.white, fontSize: 28),
            ),
          ],
        ),
      ),
    );
  }
}
