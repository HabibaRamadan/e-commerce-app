import 'package:ecommerce_app/controllers/cart-controller.dart';
import 'package:ecommerce_app/controllers/favorite-controller.dart';
import 'package:ecommerce_app/controllers/payment-controller.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/utilities/router.dart';
import 'package:ecommerce_app/utilities/routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main()async {
 WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp();
 final prefs = await SharedPreferences.getInstance();
 final ids =  prefs.getStringList('favoriteIds');
 await PaymentController.initDio();

 
 runApp(  Ecommerce_App(ids: ids!=null?ids.toSet():{}));
}

class Ecommerce_App extends StatelessWidget {
   final Set<String> ids;
  const Ecommerce_App({super.key, required this.ids}
  );
  
  @override
  Widget build(BuildContext context){
   return MultiProvider(
   providers:[
    Provider<AuthBase>(create: (context)=>Auth() ) ,
    ChangeNotifierProvider<CartController>(create: (context)=>CartController(),lazy: false ,),
    ChangeNotifierProvider<FavoriteController>(create: (context)=>FavoriteController(ids: ids),lazy: false ,),
   ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFE5E5E5),
        primaryColor: Colors.red,
       inputDecorationTheme: InputDecorationTheme(
        labelStyle:Theme.of(context).textTheme.titleMedium ,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(2.0),
          borderSide: const BorderSide(
            color: Colors.white
          )
        ),   
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(2.0),
          borderSide: const BorderSide(
            color: Colors.white
          )
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(2.0),
          borderSide: const BorderSide(
            color: Colors.red
          )
        ), 
        focusedErrorBorder:OutlineInputBorder(
          borderRadius: BorderRadius.circular(2.0),
          borderSide: const BorderSide(
            color: Colors.red
          )
        ),      
       )
      ),
      onGenerateRoute: onGenerateRoute,
      initialRoute: AppRoutes.landingPageRoute,
      
     ),
   );
  }

}

