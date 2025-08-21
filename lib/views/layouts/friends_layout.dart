import 'package:flutter/material.dart';
import 'package:flutter_components/extensions/ext_context.dart';
import 'package:flutter_components/views/screens/friend_add_screen.dart';
import 'package:flutter_components/views/screens/friend_requests.dart';
import 'package:flutter_components/views/screens/your_friends.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../helpers/colors.dart';

class FriendsLayout extends StatelessWidget {
  const FriendsLayout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        actions: [
          IconButton(
            onPressed: (){
              context.openScreen(FriendAddScreen(),

              );
            }, icon: Icon(Icons.search)
          )
        ],
      ),

     body:SafeArea(
       child:Column(
         children: [
           Padding(
             padding: const EdgeInsets.only(right:300.0),
             child: Text("Friends",
             style:TextStyle(
               color:logoColor,
               fontSize: 30
             )
             ),
           ),
           ButtonBar(
               alignment: MainAxisAlignment.start,

             children: [
               ElevatedButton(
                 onPressed:(){
                   context.openScreen(FriendRequests());
                 },
                 child:Text("Friend Requests")
               ),
               ElevatedButton(
                   onPressed:(){
                     context.openScreen(YourFriends());
                   },
                   child:Text("Your Friends")
               )
             ],
           )
         ],
       )
     ),
    );
  }
}
