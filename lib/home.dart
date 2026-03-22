import 'package:benimilksorucevapoyunum/myquestion.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.flutter_dash,size: 200,),
            Text("Flutter Bilgi Testimize Hoşgeldiniz",style: TextStyle(color: Colors.white,fontSize: 22)),
            SizedBox(height: 30,),
            Container(child: TextButton(onPressed: ()=>{Navigator.push(context, MaterialPageRoute(builder: (context)=>const Myquestion()))}, child: Text("Start Quiz",style: TextStyle(color: Colors.white,fontSize: 18),)),decoration: BoxDecoration(border: Border.all(style: BorderStyle.solid,),borderRadius: BorderRadius.circular(20)),)
          ],
        ),
      ),
    );
  }
}