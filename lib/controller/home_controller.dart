import 'dart:convert';
import 'dart:developer';

import 'package:flutter_components/controller/friend_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../helpers/constants.dart';


class HomeController extends GetxController {
var friendsController = Get.put(FriendsController(currentUserId: supabase.auth.currentUser!.id));

  RxList<Map<String, dynamic>> posts = RxList([]);
  RxList<Map<String,dynamic>> likes = RxList([]);

  Future<String> createPost(String text) async {
    var response = '';
    await supabase.from("posts").insert({
      'content': text,
      'user_id': supabase.auth.currentUser!.id
    }).then((data) {
      log(jsonEncode(data));
    }).catchError((e) {
      response = e.toString();
    });
    return response;
  }

  @override
  void onInit() {
    fetchUserPosts();

    super.onInit();
  }


  Future<void> fetchUserPosts() async {
    try {
      if(friendsController.friendIds.isEmpty){
        await friendsController.fetchFriendsIds();
      }
      var friendIds = friendsController.friendIds;
      final data = await supabase
          .from('posts')
          .select('id,created_at, content, commenter:user_id(name),user_id')
          .inFilter('user_id', friendIds);
      log(jsonEncode(data), name: 'User Posts');
      posts.value = data;
    } catch (e) {
      log(e.toString());
      Get.snackbar("Error", "Failed to fetch posts. Please try again.");
    }
  }


  Future<void> addLikes(bool isLiked, int postId) async {
    var response = await supabase.from("likes").insert(

        {'is_liked': isLiked, 'user_id': supabase.auth.currentUser!.id,'post_id':postId});

  }
Future<void> removeLikes(int postId,bool isLiked,String likeId) async {
  await supabase.from("likes").delete();
}
  Future<void> deletePost(var id) async {
    var response = await supabase.from('posts').delete().eq('id', id);
  }

  Future<void> updatePOst(var text,  id) async {
    var response =
        await supabase.from('posts').update({'content': text}).eq('id', id);
  }
}
