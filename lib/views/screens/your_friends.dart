import 'package:flutter/material.dart';
import 'package:flutter_components/controller/friend_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../helpers/constants.dart';

class YourFriends extends StatelessWidget {
  const YourFriends({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var loading = false.obs;
    var controller = Get.put(FriendsController(currentUserId: supabase.auth.currentUser!.id));
    return Scaffold(
      appBar: AppBar(
          title: Text('Your Friends', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.blue[800],
        ),

      body:controller.friends.isEmpty?Center(child:Text("No Friends added Yet")):ListView.builder(itemBuilder: (_,index){
        var item =controller.friends[index];
        return Card(
          margin: EdgeInsets.only(left:10,right:10,top:10),
          elevation: 3,
          child: ListTile(
            title:Text(item['friend_id']['name']),
            trailing:IconButton(
              onPressed: (){
                controller.removeFriend(item['id']);
                controller.fetchFriends();
              },
              icon: Icon(Icons.delete,
              color: Colors.red,
              ),
            )
          ),

        );
      },itemCount:controller.friends.length)
    );
  }
}
