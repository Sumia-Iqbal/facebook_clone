import 'package:flutter/material.dart';
import 'package:flutter_components/helpers/colors.dart';
import 'package:flutter_components/views/screens/home_screen.dart';

import 'package:flutter_components/views/screens/login_sign_up_screen.dart';
import 'package:get/get.dart';

import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'controller/friend_controller.dart';
import 'controller/home_controller.dart';
import 'helpers/constants.dart';

void main()async {

  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://tqxxpipbzfsbcznlbhxf.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRxeHhwaXBiemZzYmN6bmxiaHhmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzA4MDczODgsImV4cCI6MjA0NjM4MzM4OH0.6VFJfEZmi5uaLHmpm0dZhYzPT6fCc7IjqwUHbvdHfu0',
  );
  initialBinding: BindingsBuilder(() {
    Get.put(FriendsController(currentUserId: supabase.auth.currentUser!.id));
    Get.put(HomeController());
  });
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(

      debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor:logoColor),
          useMaterial3: true, // Enables Material 3 design
        ),
      home: supabase.auth.currentUser!=null?HomeScreen():LoginSignUpScreen()
    );
  }
}

