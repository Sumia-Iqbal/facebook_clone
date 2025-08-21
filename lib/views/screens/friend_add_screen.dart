import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/friend_controller.dart';
import '../../helpers/constants.dart';

class FriendAddScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    var loading = false.obs; // Reactive variable
    var controller = Get.put(
        FriendsController(currentUserId: supabase.auth.currentUser!.id));
    var searchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Container(
          width:MediaQuery.of(context).size.width *0.8,
          decoration:BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(25)
          ),
          child: Padding(
            padding: const EdgeInsets.only(left:12.0),
            child: TextFormField(

              decoration: const InputDecoration(hintText: 'Search for friends',
              enabledBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                 focusedBorder:  InputBorder.none
              ),
              controller: searchController,
            ),
          ),
        ),
      ),
      body: Obx(() {
        return Center(
          child: ElevatedButton(
            onPressed: loading.value
                ? null
                : () async {
              var receiverId =
              await controller.fetchUserId(searchController.text);

              if (receiverId != null) {
                loading.value = true; // Start loading
                try {
                  await controller.sendFriendRequest(receiverId);
                  Get.snackbar("Request Sent",
                      "Friend request sent successfully!");
                } catch (e) {
                  Get.snackbar("Error", "Failed to send request.");
                } finally {
                  loading.value = false; // Stop loading
                }
              } else {
                Get.snackbar("Error", "User not found.");
              }
            },
            child: loading.value
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text("Send Request"),
          ),
        );
      }),
    );
  }
}
