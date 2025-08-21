import 'package:flutter/material.dart';

class NewScreen extends StatelessWidget {
  const NewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int selectedIndex = 0;
    const List<Widget> screens = [];
    return Scaffold(
     appBar:AppBar(
       title:Text("AlUmmah Leader's Institute",
       style:TextStyle(
         fontWeight:FontWeight.bold,
         color:Colors.black
       ))
     ),
      body: Text("")
    );
  }
}
