import 'package:flutter/material.dart';
import 'package:flutter_components/extensions/ext_context.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controller/home_controller.dart';
import '../../helpers/colors.dart';

class CreatePost extends StatelessWidget {
  var editText;

  @override
  Widget build(BuildContext context) {
    var loading = false.obs;
    var controller = Get.put(HomeController());
    var postController = TextEditingController();
    var image = 'https://loremflickr.com/200/200?random';
    return Scaffold(
        appBar: AppBar(
            title: Text("Create Post"),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: Container(
                  width: 70,
                  height: 40,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: logoColor
                  ),
                  child: Obx(() {
                    return TextButton(
                        onPressed: loading.value ? null : () async {
                          var text = postController.text;
                          if (text.isEmpty) {
                            return;
                          }
                          await HomeController().createPost(text).then((_) {
                            context.pop();
                          }).catchError((e) {
                            context.showSnackBar(e.toString());
                          });
                        },
                        child: Text("Post",
                            style: TextStyle(
                                color: Colors.white
                            )
                        )

                    );
                  }),
                ),
              )
            ]
        ),
        body: SingleChildScrollView(
          child: Column(
              children: [
                Row(
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                          image:
                          DecorationImage(
                              image: NetworkImage(image), fit: BoxFit.fill),
                        ),
                      ),
                      SizedBox(width: 12),
                      Column(
                          children: [
                            Text("Sumia Iqbal",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold
                                )),
                            Text("Here")
                          ]
                      )
                    ]
                ),
                SizedBox(height: 16.0),
          
                Container(
                  decoration: BoxDecoration(

                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextFormField(
          
                        decoration: InputDecoration(
          
                            hintText: 'Whats on your mind',
                            hintStyle: TextStyle(
                              color: Colors.grey,
          
                            ),
                            enabledBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none
                        ),
                        maxLines: 10,
                        controller: postController
                    ),
                  ),
                ),
          
              ]
          ),
        )
    );
  }
}
