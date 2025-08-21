import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';

import '../helpers/constants.dart';

class PostDetailsController extends GetxController {
  int postId;

  PostDetailsController({required this.postId});

  RxList<Map<String, dynamic>> comments = RxList([]);

  @override
  void onInit() {
    // fetchComments();
    fetchComments();
    super.onInit();
  }

  void fetcCommentsStream() {
    supabase
        .from('comments')
        .stream(primaryKey: ['id'])
        .eq('post_id', postId)
        .order('created_at', ascending: false)
        .listen((data) {
          comments.value = data;
          log(jsonEncode(data), name: 'comments');
        });
  }

  Future<void> fetchComments() async {
    supabase
        .from('comments')
        .select('*')
        .eq('post_id', postId)
        .then((data) {
      comments.value = data;
      log(jsonEncode(data), name: 'comments');
    });
  }

  Future<void> addComments(String text) async {
    await supabase.from('comments').insert({'content': text, 'post_id': postId});
  }

  Future<void> updateComments(String text, int comment_id) async {
    await supabase.from('comments').update({'content': text}).eq('id', comment_id);
  }

  Future<void> deleteComment(int id) async {
    await supabase.from('comments').delete().eq('id', id);
  }
}
