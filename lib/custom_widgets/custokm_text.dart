import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  CustomText({required this.text,required this.color,required this.fontSize,
this.fontWeight,
    this.fontstyle
  });
 var color;
 var text;
 var fontSize;
 var fontWeight;
 var fontstyle;
 var padding;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding?? EdgeInsets.only(top:24.0),
      child: Text(text,
        style:TextStyle(
          color:color,
          fontSize:fontSize,
          fontWeight:fontWeight,
          fontStyle: fontstyle
        )
      ),
    );
  }
}
