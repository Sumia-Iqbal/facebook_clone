import 'package:flutter/material.dart';
import 'package:flutter_components/controller/post_detail_controller.dart';
import 'package:flutter_components/extensions/ext_context.dart';
import 'package:flutter_components/views/layouts/items_post.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/home_controller.dart';
import '../../helpers/colors.dart';

class HomeLayout extends StatelessWidget {
  const HomeLayout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    var isLiked = false.obs;
    var controller = Get.put(HomeController());
    var image = 'https://loremflickr.com/200/200?random';
    return Scaffold(

        body: Column(children: [
          Padding(
            padding: EdgeInsets.only(top: 20.0, left: 10, right: 8.0),
            child:
            Row(children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                  image:
                  DecorationImage(image: NetworkImage(image), fit: BoxFit.fill),
                ),
              ),

              SizedBox(width: 8),
              Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.0),
                    height: 50,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(29.0),
                        border: Border.all(color: Colors.black)),
                    child: TextFormField(
                        decoration: InputDecoration(
                            hintText: "Ask Meta AI or search",
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none)),
                  )),
              IconButton(
                icon: Icon(Icons.photo_library, color: Colors.green),
                onPressed: () {},
              ),
            ]),

          ),
          SizedBox(height:8.0),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
                children:[

                  Container(
                      height:200,
                      width:120,
                      decoration:BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.red,
                        image:DecorationImage(image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0lLi3GpLtkNFP2uKHSr_nRBkNbCzjZRCrKA&s"),
                          fit: BoxFit.fill

                        )
                      )
                  ),
                  SizedBox(width:12.0),
                  Container(
                      height:200,
                      width:120,
                      decoration:BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.red,
                        image:DecorationImage(image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7UkZ2hPmmgdc9nX076wESjBXuqZlOBStc6A&s"),
                        fit: BoxFit.fill
                        )

                      )
                  ),
                  SizedBox(width:12.0),
                  Container(
                    height:200,
                   width:120,
                      decoration:BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.red,
                          image:DecorationImage(image: NetworkImage("https://m.media-amazon.com/images/I/71LUPuj+9AL._AC_UF350,350_QL80_.jpg"),
                              fit: BoxFit.fill
                      )
                  )),
                  SizedBox(width:12.0),
                  Container(
                      height:200,
                      width:120,
                      decoration:BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.red,
                          image:DecorationImage(image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSG_EVi5NXaLirinSU6PQ8_0ttiPh3CU6xClw&s"),
                              fit: BoxFit.fill
                      ),)
                  )
               ]

            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.posts.isEmpty) {
                return Center(
                    child: Text("No posts Yet",
                    style:TextStyle(fontWeight: FontWeight.bold,
                    fontSize:20
                    ))
                );
              }
              return RefreshIndicator(
                onRefresh: controller.fetchUserPosts,
                child: ListView.builder(
                  itemBuilder: (_, index) {
                    var item = controller.posts[index];
                    return
                      ItemsPost(post: item);
                  },
                  itemCount: controller.posts.length,
                ),
              );
            }),
          )
        ]),
    );
  }
}
