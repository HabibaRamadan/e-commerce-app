
import 'package:ecommerce_app/models/user.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/services/firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class AuthController extends ChangeNotifier {
 final AuthBase auth ;
 final name = TextEditingController();
 final email = TextEditingController();
 final password = TextEditingController();
 final store = FireStoreServices.instance;
 final formkey = GlobalKey<FormState>();
 final emailFocusNode= FocusNode();
 final passwordFocusNode = FocusNode();
 Widget suffixIcon = const Icon(Icons.visibility_off);
 bool ispassword = true;   
 //constructor

 AuthController({
 required this.auth,
 }
 );

 changeicon() {
    if (ispassword == true) {
      suffixIcon = const Icon(Icons.visibility);
      ispassword = !ispassword;
    } else {
      suffixIcon = const Icon(Icons.visibility_off);
      ispassword = !ispassword;
    }
    notifyListeners();
  }






Future<void>logSubmit(UserModel user)async{
    try{
        await auth.loginWithEmailAndPassword( user.email,user.password ).then((value)  
         {
          String uid = auth.currentUser!.uid;
         store.updateData(
          path: 'Users/$uid', 
          data:{
            'ucolor':true
          });
          } 
        );      
        }catch(error){
          rethrow;
        }
      

}
Future<void>signSubmit(UserModel user)async{
  try{
  await auth.signUpWithEmailAndPassword(user.email,user.password).then(
    (value) {
     String uid = auth.currentUser!.uid;
       store.setData(
       path: 'Users/$uid', 
       data: user.toMap(uid,true)
        );
      } 
          ); 
  }catch(e){
    rethrow;
  }

}



Future<void>logOut()async 
{
  try{
  String uid = auth.currentUser!.uid; 
  store.updateData(
   path:  'Users/$uid', 
   data: {
     'ucolor': false
   }
   );
  await auth.signOut();
  }catch(e){
  rethrow;
  }

  
}  


 
}



