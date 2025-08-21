import 'package:flutter/material.dart';
import 'package:flutter_components/extensions/ext_context.dart';
import 'package:flutter_components/views/layouts/friends_layout.dart';
import 'package:flutter_components/views/layouts/home_layout.dart';
import 'package:flutter_components/views/layouts/notification_layout.dart';
import 'package:flutter_components/views/screens/login_sign_up_screen.dart';
import 'package:flutter_components/views/screens/new_screen.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/auth_controller.dart';
import '../../helpers/colors.dart';
import '../../helpers/constants.dart';
import 'create_post.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(AuthController());
    var layoutsData = {
      'home': HomeLayout(),
      'friends': FriendsLayout(),
      'notification': NotificationLayout()
    };
    return DefaultTabController(
        length: layoutsData.length,
        child: Scaffold(
            appBar: AppBar(
              leading: Text('facebook',
                  style: TextStyle(
                    fontSize: 40,
                    color: logoColor,
                  )),
              leadingWidth: 400,
              actions: [


                  IconButton(onPressed: () async {
                     await supabase.auth.signOut();
                     context.openScreen(LoginSignUpScreen());
                  }, icon: Icon(Icons.logout),),
                   IconButton(
                      icon: Icon(
                        Icons.add,
                        color: Colors.black,
                      ),
                      onPressed: () {

                          showMenu(
                              context: context,
                            position: RelativeRect.fromLTRB(
                            MediaQuery.of(context).size.width - 150,
                          kToolbarHeight + 10,
                          10,
                          0,
                          ),
                            items: [

                              PopupMenuItem(
                                value: 'post',
                                child: Row(
                                  children: [
                                    Icon(Icons.post_add, color: Colors.black),
                                    SizedBox(width: 10),
                                    Text("Post"),
                                  ],
                                ),
                              ),

                              PopupMenuItem(
                                onTap: (){context.openScreen(NewScreen());},
                                value: 'images',
                                child: Row(
                                  children: [
                                    Icon(Icons.image, color: Colors.black),
                                    SizedBox(width: 10),
                                    Text("Upload Image"),

                                  ],
                                ),
                              )
                            ]).then((value){
                          if(value == 'post'){
                            context.openScreen(CreatePost());
                          }
                          else  {
                            print('Create Image selected');

                          }
                        });

                      }),
                IconButton(icon: Icon(Icons.search), onPressed: () {}),
                IconButton(
                    icon: Icon(Icons.message, color: Colors.black),
                    onPressed: () {}),
              ],
              bottom: TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.home), ), // Home Tab
                  Tab(icon: Icon(Icons.people), text: 'Friends'), // Friends Tab
                  Tab(icon: Icon(Icons.notifications), text: 'Notifications'),
                ]
                    // layoutsData.keys.map((e) => Tab(text: e,),)
                    .toList(),
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorColor: logoColor,
              ),
            ),
            body: TabBarView(children: layoutsData.values.toList())));
  }
}
