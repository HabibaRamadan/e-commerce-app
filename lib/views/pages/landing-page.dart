import 'package:ecommerce_app/controllers/auth-controller.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/views/pages/login-page.dart';
import 'package:ecommerce_app/views/pages/bottomnav-page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LandingPage extends StatelessWidget{
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
     final auth = Provider.of<AuthBase>(context);
    return StreamBuilder<User?> (
      stream: auth.authStateChanges(),
      builder:(context, snapshot) {
       if(snapshot.hasData)
       {
           final user = snapshot.data;
           debugPrint(user!.email);
           return BottomNavPage(); 
             
       }else{
        return ChangeNotifierProvider<AuthController>(
          create: (context) => AuthController( auth: auth),
          child: const LoginPage());
       }
         
      },
      
      
      ) ;
  }


}