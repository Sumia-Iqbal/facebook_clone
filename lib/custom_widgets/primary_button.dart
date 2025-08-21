import 'package:flutter/material.dart';



class PrimaryButton extends StatelessWidget {
  var onTap;
  var title;
  var fontSize;
  var textColor;

  PrimaryButton({
    required this.onTap,
    required this.title,
    required this.fontSize,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child:
          Text(title, style: TextStyle(fontSize: fontSize, color: textColor)),
      onTap: onTap,
    );
  }
}
