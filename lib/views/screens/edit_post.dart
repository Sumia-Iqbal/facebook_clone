import 'package:flutter/material.dart';
import 'package:flutter_components/extensions/ext_context.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../controller/home_controller.dart';
import '../../helpers/colors.dart';

class EditPost extends StatelessWidget {
var text;
var id;
  EditPost({required this.text,required this.id});

  @override
  Widget build(BuildContext context) {
    var loading = false.obs;
    var postController =TextEditingController(
      text: text.toString()
    );
    var image = 'https://loremflickr.com/200/200?random';
    return Scaffold(
        appBar: AppBar(
            title: Text("Edit Post now"),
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
                          await HomeController().updatePOst(text,id).then((_) {
                            context.pop();
                            HomeController().fetchUserPosts();
                          }).catchError((e) {
                            context.showSnackBar(e.toString());
                          });
                        },
                        child: Text("Edit",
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
