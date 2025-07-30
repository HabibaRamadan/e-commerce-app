import 'package:ecommerce_app/controllers/profile-controller.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/utilities/router.dart';
import 'package:ecommerce_app/views/pages/login-page.dart';
import 'package:ecommerce_app/views/widgets/button-item.dart';
import 'package:ecommerce_app/views/widgets/profile-items.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class ProfilePage extends StatelessWidget{
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
final auth = Provider.of<AuthBase>(context);
final size = MediaQuery.of(context).size;
   return ChangeNotifierProvider(
    create: (context)=>ProfileController(),
     child: Consumer<ProfileController>(
      builder: (context, profile, child) {
       return  Scaffold(
         body: SingleChildScrollView(
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
             children: [
              SizedBox(
              width: size.width,
              height: size.height*0.09, 
              ),
               SizedBox(
                width:size.width,
                height: size.height*0.2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal:17.0),
                      child: Text('My Profile',style: Theme.of(context).textTheme.headlineMedium,),
                    ),
                    Row(
                      children: [
                     MaterialButton(
                        onPressed: () => profile.pickImageFromGallery(),
                           child:  profile.profileImage == null ?Container(
                               height:90 ,
                               width: 150,
                              clipBehavior: Clip.antiAlias,
                              decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                                ),          
                                  child: Image.asset("assets/images/download.jpg",)         
                                 ) :CircleAvatar(
                                    radius: 45,
                                    backgroundImage: profile.profileImage == null ? 
                                    const AssetImage("assets/images/download.jpg") : 
                                    FileImage(profile.profileImage!) as ImageProvider,
                            
                                    ),
                              ),                                 
                       Column(children: [
                         Text(auth.currentUser!.displayName ?? "",
                         style: Theme.of(context).textTheme.titleMedium,),
                          Text(auth.currentUser!.email ?? "",
                          style: Theme.of(context).textTheme.titleSmall,)
                       ],)
                    ],)
                  ],
                ),
                ),
              const Padding(
                 padding:  EdgeInsets.symmetric(horizontal: 15.0),
                 child:  profileItems(),
               ),
               SizedBox(height: size.height*0.1,),
           Button(
            width: size.width,
            height: size.height*0.05,
            onpressed: (){
              auth.signOut();
              navigateTo(context,const LoginPage());
            }, 
            text: 'Sign Out'
            )
             ],
           ),
         )
          
         

        
     );
      },),
   ) ; 


}
}
