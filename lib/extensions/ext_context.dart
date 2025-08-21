import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

extension ExtContext on BuildContext{
  Color get primaryColor => Theme.of(this).primaryColor;

  void showSnackBar(String message){
    ScaffoldMessenger.of(this).showSnackBar(SnackBar(content:Text(message)));
  }
  void openScreen(screen){
    Navigator.push(
      this,
      MaterialPageRoute(
        builder: (context) => screen,
      )
    );
  }
  void pop(){
    Navigator.pop(this);
  }
}