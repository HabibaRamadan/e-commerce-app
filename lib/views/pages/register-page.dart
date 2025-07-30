import 'package:ecommerce_app/controllers/auth-controller.dart';
import 'package:ecommerce_app/models/user.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/utilities/routes.dart';
import 'package:ecommerce_app/views/pages/login-page.dart';
import 'package:ecommerce_app/views/widgets/reusable-widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatelessWidget{
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
      final auth = Provider.of<AuthBase>(context);
    return  ChangeNotifierProvider<AuthController>(
      create: (_)=>AuthController(auth:auth),
      child: Scaffold(  
        resizeToAvoidBottomInset: false,   
        body: Consumer<AuthController>(
          builder:(context, value, child) {
            return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
              horizontal:35.0,
              vertical:40.0 
               ),
              child: Form(
                key: value.formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Register',
                    style: Theme.of(context).textTheme.headlineSmall
                    ),
                    const SizedBox(height: 65.0,),
                    textFormField(
                      radius: 10.0,
                    controller: value.name,
                    textInputAction:TextInputAction.next ,
                    textInputType:TextInputType.emailAddress,
                     labeltext:'Name', 
                     hinttext:'Enter your name' , 
                    validator: (value)=> value!.isEmpty?'Please enter your name': null
                    ),      

                    const SizedBox(height:20.0,),

                    textFormField(
                      radius: 10.0,
                    controller: value.email,
                    textInputAction:TextInputAction.next ,
                    textInputType:TextInputType.emailAddress,
                     labeltext:'Email', 
                     hinttext:'Enter your email' , 
                    validator: (value)=> value!.isEmpty?'Please enter your email': null
                    ),      
                    const SizedBox(height: 20.0,),
                     textFormField(
                      radius: 10.0,
                      controller: value.password,
                      textInputAction:TextInputAction.none ,
                      textInputType:TextInputType.visiblePassword ,           
                       labeltext: 'Password', 
                       hinttext: 'Enter your password', 
                       validator: (value)=>value!.isEmpty?'Please enter your password': null
                       ),
                     
                     const SizedBox(height: 55.0,),
                     button(
                      onPressed:(){
                       if(value.formkey.currentState!.validate()){                        
                         value.signSubmit(
                          UserModel(
                            name: value.name.text, 
                            email: value.email.text, 
                            password:value.password.text,)); 
                         Navigator.of(context).pushNamed(AppRoutes.homePageRoute);            
                        } 
                      } ,
                      text:'Register', 
                      context: context 
                      ),
                     const SizedBox(height: 10.0,),
                     Align(
                      alignment: Alignment.center,
                       child: InkWell(
                        child:const Text(
                        'Have an acount? Login'
                          ),
                         onTap: (){
                         Navigator.push(context,MaterialPageRoute(
                          builder: (context)=>const LoginPage()
                          ));
                     
                         },
                       ),
                     ),
                     const Spacer(),
                     Center(
                    child:Text(
                    'Or Resiter With' ,
                     style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                    const SizedBox(height: 20.0,),
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                       Container(
                        width:80,
                        height:80,
                        decoration:BoxDecoration(
                         color:Colors.white,
                         borderRadius:BorderRadius.circular(18.0),  
                        ),
                       ) ,
                    const SizedBox(width: 20.0,),
                      Container(
                        width:80,
                        height:80,
                        decoration:BoxDecoration(
                         color:Colors.white,
                         borderRadius:BorderRadius.circular(18.0),  
                        ),
                      ),
                      ],
                   )
                ],
              ),
             ),
          ),        
        );
      }) ,
    ),
  );
    
    
     
      
    
    
  }
}