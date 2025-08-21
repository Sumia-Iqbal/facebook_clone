import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_components/controller/auth_controller.dart';
import 'package:flutter_components/custom_widgets/custokm_text.dart';
import 'package:flutter_components/custom_widgets/divider_row.dart';
import 'package:flutter_components/extensions/ext_context.dart';
import 'package:flutter_components/helpers/colors.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/constants.dart';
import 'home_screen.dart';

class LoginSignUpScreen extends StatelessWidget {
  const LoginSignUpScreen({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    var controller = Get.put(AuthController());
    var emailController = TextEditingController();
    var passwordController = TextEditingController();
    var loading = false.obs;
    var formKey = GlobalKey();
    return Scaffold(
      body: SafeArea(child: Center(

        child: Padding(
          padding: const EdgeInsets.only(top: 100.0),
          child: Form(
            key: formKey,
            child: Column(
                children: [
                  Text('facebook',
                      style: TextStyle(
                          fontSize: 40,
                          color: logoColor
                      )),
                  SizedBox(height: 16),
                  Container(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24.0, vertical: 12.0),
                        child: Column(
                            children: [
                              Container(
                                height: 46,
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: bgTextField,
                                  borderRadius: BorderRadius.circular(12),

                                ),
                                child: Obx(() {
                                  return TextFormField(
                                    controller: emailController,
                                    readOnly: loading.value,
                                    decoration: InputDecoration(
                                        hintText: "Mobile number or email address",
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        disabledBorder: InputBorder.none,
                                        hintStyle: TextStyle(
                                            color: hintColor,
                                            fontSize: 14
                                        )

                                    ),
                                  );
                                }),
                              ),
                              SizedBox(height: 12),
                              Container(
                                height: 46,
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: bgTextField,
                                  borderRadius: BorderRadius.circular(12),

                                ),
                                child: Obx(() {
                                  return TextFormField(
                                    controller: passwordController,
                                    readOnly: loading.value,
                                    decoration: InputDecoration(
                                        hintText: "Password",
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        disabledBorder: InputBorder.none,
                                        hintStyle: TextStyle(
                                            color: hintColor,
                                            fontSize: 14
                                        )

                                    ),
                                  );
                                }),
                              ),
                              SizedBox(
                                  height: 25
                              ),
                              Container(
                                height: 47,
                                width: 342,
                                decoration: BoxDecoration(
                                    color: logoColor,
                                    borderRadius: BorderRadius.circular(12)
                                ),
                                child: TextButton(
                                  onPressed: () async {
                                 var response = await controller.loginUser(emailController.text, passwordController.text);
                                 if(response == 'success'){
                                  context.openScreen(HomeScreen());
                                 }
                                 else{
                                   context.showSnackBar(response);
                                 }
                                  },
                                  child: Text("Login",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20
                                      )),

                                ),
                              ),
                              CustomText(text:
                              "Forgotten Password?",
                                color: logoColor,
                                fontSize: 16.0,),
                              DividerRow(),
                              SizedBox(height: 40),
                              Container(height: 44,
                                  width: 238,
                                  decoration: BoxDecoration(
                                      color: greenColor
                                  ),
                                  child: TextButton(
                                    onPressed: loading.value ? null : () async {
                                      var password = passwordController.text;
                                      var email = emailController.text;
                                      var response = await controller
                                          .createUser(
                                          email, password);
                                      if (response == 'success') {
                                        log(response.toString());
                                        loading.value = true;
                                        await Supabase.instance.client.from(
                                            'users')
                                            .insert({
                                          'password': password,
                                          'email': email,
                                          'id': supabase.auth.currentUser!.id
                                        })
                                            .then((e) {
                                          context.showSnackBar(
                                              "user created succesfully");
                                          context.openScreen(HomeScreen());
                                        }).
                                        catchError((e) {
                                          log(e.toString());
                                          context.showSnackBar(e.toString());
                                        });
                                        // context.openScreen(HomeScreen());
                                      } else {
                                        context.showSnackBar(response);
                                      }
                                      loading.value = false;
                                    },
                                    child: Text(
                                      "Create New Account", style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                    ),
                                    ),
                                  )
                              )
                            ]
                        ),
                      )
                  )
                ]
            ),
          ),
        ),
      ),
      ),
    );
  }
}
