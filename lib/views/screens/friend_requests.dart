import 'package:flutter/material.dart';
import 'package:flutter_components/extensions/ext_context.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/friend_controller.dart';
import '../../helpers/constants.dart';

class FriendRequests extends StatelessWidget {
  const FriendRequests({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(
        FriendsController(currentUserId: supabase.auth.currentUser!.id));
    return Scaffold(
      appBar:AppBar(
        title:Text("Friend Requests")
      ),
      body: controller.friendRequests.isEmpty
          ? Center(
          child: Text("No Friend Requests Yet"))
          : RefreshIndicator(
            onRefresh:controller.fetchFriendRequests,
            child: ListView.builder(
                itemBuilder: (_, index) {
                  var item = controller.friendRequests[index];
                  final requestId = item['id']; // Request table's primary key
                  final senderId = item['sender_id']; // Friend request sender ID (uuid)
                  final receiverId = item['receiver_id'];


                  return Column(
                    children: [
                      Card(
                        child: ListTile(
                            title: Column(
                              children: [
                                Text("Friend Request from  ${item['sender_id']['name']}",
                                style:TextStyle(
                                  fontSize:20,
                                  fontWeight:FontWeight.bold

                                )
                                ),

                              ],
                            ),
                          trailing:  Column(
                            children: [
                              Container(
                                decoration:BoxDecoration(
                                color:Colors.green,
                                  borderRadius: BorderRadius.circular(20)
                                ),
                                child: TextButton(
                                  onPressed: () async {
                                    await controller.acceptFriendRequest(requestId,senderId,receiverId);
                                    context.pop();
                                  },
                                  child: Text("Accept Request"),
                                ),
                              ),
                            ],
                          ),

                        ),
                      ),
                      SizedBox(height:8.0),
                      Padding(
                        padding: const EdgeInsets.only(left:40.0),
                        child:
                        TextButton(
                              onPressed: () async {

                              },
                              child: Text("Reject Request"),
                            ),

                        ),


                    ],
                  );
                },
                itemCount: controller.friendRequests.length),
          ),
    );
  }
}


