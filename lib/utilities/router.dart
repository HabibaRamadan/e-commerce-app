import 'package:ecommerce_app/utilities/routes.dart';
import 'package:ecommerce_app/views/pages/bottomnav-page.dart';
import 'package:ecommerce_app/views/pages/landing-page.dart';
import 'package:flutter/cupertino.dart';
import 'package:ecommerce_app/views/pages/credit_card_form_page.dart';

Route<dynamic>?onGenerateRoute(RouteSettings settings){
  switch (settings.name){         // هنا يقصد اسم الصفحه
  
     case AppRoutes.homePageRoute:
      return CupertinoPageRoute(
        builder: (_)=> BottomNavPage(),
        settings: settings
         );  
      case AppRoutes.landingPageRoute : 
       return CupertinoPageRoute(builder: (_)=>const LandingPage() ); 
      case AppRoutes.creditCardFormRoute:
        return CupertinoPageRoute(
          builder: (_) => const CreditCardFormPage(),
          settings: settings,
        );
   
  }
  return null;
      
}

Future navigateTo(context, Widget page, {dynamic argu,bool root= false }) {
  return Navigator.of(context,rootNavigator:root).push( CupertinoPageRoute(
    builder: (_) => page,
    settings: RouteSettings(arguments:argu )
    
    ));
}

