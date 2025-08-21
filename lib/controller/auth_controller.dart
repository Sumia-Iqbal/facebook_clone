
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helpers/constants.dart';
class AuthController {

 Future<String> createUser(String email, String password) async {
  try {
   var response = await supabase.auth.signUp(
       email: email, password: password);
   if (response.user != null) {
    return "success";
   } else {
    return "went  something wrong";
   }
  }
  catch(e){
   return e.toString();
  }
 }
 Future<String> loginUser(String email, String password) async {
  try {
   var response = await supabase.auth.signInWithPassword(
       email: email, password: password);
   if (response.user != null) {
    return "success";
   } else {
    return "went  something wrong";
   }
  }
  catch(e){
   return e.toString();
  }
 }


}




