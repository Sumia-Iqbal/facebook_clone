import 'dart:convert';
import 'dart:developer';
import 'package:get/get.dart';

import '../helpers/constants.dart';

class FriendsController extends GetxController {
  RxList friendRequests = RxList([]);
  RxList friends = RxList([]);
  RxList friendIds = RxList([]);
  var currentUserId;

  FriendsController({required this.currentUserId});

  @override
  void onInit() {
    super.onInit();
    fetchFriendRequests();
    fetchFriends();
    fetchFriendsIds();
  }

  Future<void> fetchFriendRequests() async {
    try {
      var data = await supabase
          .from('requests')
          .select('id,sender_id(name),sender_id,receiver_id')
          .eq('receiver_id', currentUserId)
          .then((data) {
        log(jsonEncode(data).toString());
        friendRequests.value = data;
      });
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> fetchFriends() async {
    try {
      final response = await supabase
          .from('friends')
          .select('id,user_id(name),friend_id(name)')
          .then((data) {
        log(jsonEncode(data,),name:'friends');
        friends.value = data;
      });
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> sendFriendRequest(var receiverId) async {
    try {

      // final existingRequest = await supabase
      //     .from('requests')
      //     .select('id')
      //     .or('sender_id.eq.$currentUserId,receiver_id.eq.$receiverId')
      //     .single();
      //
      // if (existingRequest != null) {
      //   Get.snackbar("Request Already Sent",
      //       "You have already sent a friend request to this user.");
      //   return;
      // }
      await supabase.from('requests').insert({
        'sender_id': currentUserId, // Current user is the sender
        'receiver_id': receiverId,
        'status': 'Pending',
      }).then((data) {
        log(jsonEncode(data));
      });
    } catch (e) {
      log(e.toString());
    }
  }


  Future<void> acceptFriendRequest(var requestId, var senderId,var receieverId) async {
    try {
      // Check if the request is already accepted
      final existingRequest = await supabase
          .from('requests')
          .select('status')
          .eq('id', requestId)
          .single();

      if (existingRequest != null && existingRequest['status'] == 'Accepted') {
        Get.snackbar("Request Already Accepted",
            "This friend request has already been accepted.");
        return;
      }
      // Update request status to 'Accepted'
      await supabase
          .from('requests')
          .update({'status': 'Accepted'}).eq('id', requestId)
          .then((data) {
        log('Request status updated: ${jsonEncode(data)}', name: 'acceptFriendRequest');
      });

      // Insert into friends table
      await supabase.from('friends').insert({
        'user_id': receieverId, // Current user
        'friend_id':senderId, // Sender of the request
      }).then((data) {
        log('Friend added: ${jsonEncode(data)}', name: 'acceptFriendRequest');
      }).catchError((e) {
        log('Error adding friend: $e', name: 'acceptFriendRequest');
      });

      // Refresh data
      await fetchFriendRequests();
      await fetchFriends();

      log('Friend request accepted for request ID: $requestId',
          name: 'acceptFriendRequest');
    } catch (e) {
      log('Error in acceptFriendRequest: $e', name: 'acceptFriendRequest');
    }
  }

  Future<void> rejectFriendRequest(int requestId) async {
    try {
      await supabase
          .from('requests')
          .update({'status': 'Rejected'}).eq('id', requestId);

      fetchFriendRequests();

      log('Friend request rejected for request ID: $requestId',
          name: 'rejectFriendRequest');
    } catch (e) {
      log('Error rejecting friend request: $e', name: 'rejectFriendRequest');
    }
  }

  Future<void> removeFriend(int friendId) async {
    try {
      await supabase.from('friends').delete().eq('id', friendId);

      fetchFriends();

      log('Friend removed: $friendId', name: 'removeFriend');
    } catch (e) {
      log('Error removing friend: $e', name: 'removeFriend');
    }
  }

  Future<String?> fetchUserId(String username) async {
    try {
      final response = await supabase
          .from('users')
          .select('id')
          .eq('name', username)
          .maybeSingle();
      if (response == null) {
        throw Exception('User not found');
      }
      return response['id'];
    } catch (e) {
      log('Error fetching user ID: $e', name: 'fetchUserId');
      return null;
    }
  }
  Future<void> fetchFriendsIds() async {
    try {
      var data = await supabase
          .from('friends')
          .select('user_id, friend_id')
          .or('user_id.eq.$currentUserId,friend_id.eq.$currentUserId')
          .then((data) {
        log(jsonEncode(data));


         friendIds.value= (data as List<dynamic>).map((row) {
          return row['user_id'] == currentUserId
              ? row['friend_id']
              : row['user_id'];
        }).toList();



      });
    } catch (e) {
      log(e.toString());
    }
  }


}
