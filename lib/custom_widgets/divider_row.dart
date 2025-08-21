import 'package:flutter/material.dart';



class DividerRow extends StatelessWidget {
  const DividerRow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(top:24.0),
      child: Row(
          children:[
            Expanded(
                child:Divider(color:Colors.black),

            ), SizedBox(width:16),
            Text(
                "or",
                style:TextStyle(
                    fontSize:13,
                    fontWeight:FontWeight.w400,
                    color:Colors.black
                )
            ),
            SizedBox(width:16),
            Expanded(child:Divider(color: Colors.black,))
          ]
      ),
    );
  }
}
