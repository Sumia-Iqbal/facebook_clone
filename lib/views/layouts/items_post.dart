import 'package:flutter/material.dart';
import 'package:flutter_components/controller/home_controller.dart';
import 'package:flutter_components/controller/post_detail_controller.dart';
import 'package:flutter_components/extensions/ext_context.dart';
import 'package:flutter_components/views/screens/create_post.dart';
import 'package:get/get.dart';

import '../../helpers/colors.dart';
import '../../helpers/constants.dart';
import '../screens/edit_post.dart';

class ItemsPost extends StatelessWidget {
  ItemsPost({required this.post});

  var post;

  @override
  Widget build(BuildContext context) {
    var postController = Get.put(HomeController());
    var controller = Get.put(
      PostDetailsController(postId: post['id']),
      tag: post['id'].toString(),
    );
    var isLiked = false.obs;
    print(post);
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                child: Icon(Icons.person), // Placeholder for profile picture
              ),
              SizedBox(width: 10),
              Text(
                post['user_id'] == supabase.auth.currentUser!.id
                    ? "You"
                    : post['commenter']?['name'] ?? "App User",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              SizedBox(width:270),

              PopupMenuButton(itemBuilder: (_){
                return [
                  post['user_id']==supabase.auth.currentUser!.id?

                  PopupMenuItem(child: Text("Delete"),

                    onTap:() async {
                    await postController.deletePost(post['id']);
                    await postController.fetchUserPosts();
                    }
                  ):PopupMenuItem(child: Text("Save post"),

                      onTap:() async {

                      }
                  ),
                  PopupMenuItem(child: Text("Edit Post"),
                      onTap: () async {
                    if(post['id']==supabase.auth.currentUser!.id){
                      context.openScreen(EditPost(text:post['content'],id: post['id'], ));

                    }
                    else{
                      context.showSnackBar('You cant edit this.');
                    }
                      },
                      value:'Edit POst'
                  ),
                ];


              })
            ],
          ),
          SizedBox(height: 15),
          Container(
            padding: EdgeInsets.only(left: 80, top: 40.0),
            height: 200,
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: ListTile(
              title: Text(post['content'] ?? 'No content',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Obx(() {
                    return TextButton(
                      onPressed: () {
                        isLiked.value = !isLiked.value;
                      HomeController().addLikes(isLiked.value, post['id']);
                      },
                      child: Row(children: [
                        Icon(Icons.thumb_up_alt_outlined,
                            color: isLiked.value ? logoColor : null),
                        Text("Like")
                      ]),
                    );
                  }),
                  SizedBox(width: 8),
                  TextButton(
                    onPressed: () {
                      showDialog(
                          context: context,
                          builder: (_) {
                            var commentController = TextEditingController();
                            var loading = false.obs;

                            return AlertDialog(
                              content: Column(
                                children: [
                                  Expanded(
                                      child: SizedBox(
                                    height: 80,
                                    width: 300,
                                    child: controller.comments.isEmpty?Center(child:Text("No posts Yet")):ListView.builder(
                                        itemBuilder: (_, index) {
                                          var item = controller.comments[index];
                                          return RefreshIndicator(
                                            onRefresh: controller.fetchComments,
                                            child:
                                            Row(
                                              children: [
                                                Container(
                                                  height:30,
                                                  width:30,
                                                  decoration:BoxDecoration(
                                                    color:Colors.red,
                                                    shape:BoxShape.circle,
                                                    image: DecorationImage(
                                                      image: NetworkImage('https://loremflickr.com/200/200?random')
                                                    )
                                                  )
                                                ),
                                                Expanded(
                                                  child: Card(
                                                    child: ListTile(
                                                      title: Text(item['content']),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                        itemCount: controller.comments.length),
                                  )),
                                  Container(
                                    padding:EdgeInsets.only(left:12.0,bottom:6.0),
                                    height:40,
                                    width: MediaQuery.of(context).size.width * 0.8,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: Colors.grey),
                                    child: TextFormField(
                                        decoration: InputDecoration(
                                            hintText: "write Your comment...",
                                             enabledBorder: InputBorder.none,
                                          disabledBorder: InputBorder.none,
                                          focusedBorder: InputBorder.none
                                        ),
                                        controller: commentController),
                                  ),
                                  Row(children: [
                                    IconButton(
                                      onPressed: () {},
                                      icon: Icon(Icons.camera_alt_outlined),
                                    ),
                                    SizedBox(width: 12.0),
                                    IconButton(
                                        onPressed: () {},
                                        icon:
                                            Icon(Icons.sticky_note_2_outlined)),
                                    SizedBox(width: 80),
                                    Obx(() {
                                      return IconButton(
                                          onPressed: loading.value ? null: () async {
                                                  loading.value = true;
                                                  var text =
                                                      commentController.text;
                                                  await controller.addComments(text);
                                                  commentController.clear();
                                                  loading.value = false;
                                                },
                                          icon: Icon(Icons.send));
                                    })
                                  ])
                                ],
                              ),
                            );
                          });
                    },
                    child: Row(children: [
                      Icon(
                        Icons.comment_sharp,
                      ),
                      Text("Comments")
                    ]),
                  ),
                  SizedBox(width: 8),
                  TextButton(
                    onPressed: () {},
                    child:
                        Row(children: [Icon(Icons.share_sharp), Text("Share")]),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
