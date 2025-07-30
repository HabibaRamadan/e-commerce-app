import 'package:ecommerce_app/controllers/auth-controller.dart';
import 'package:ecommerce_app/models/user.dart';
import 'package:ecommerce_app/utilities/routes.dart';
import 'package:ecommerce_app/views/pages/register-page.dart';
import 'package:ecommerce_app/views/widgets/button-item.dart';
import 'package:ecommerce_app/views/widgets/reusable-widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  Future<void> exception(context, AuthController value) async {
    try {
      await value.logSubmit(UserModel(name: value.name.text, email: value.email.text, password: value.password.text));
      Navigator.of(context).pushNamed(AppRoutes.homePageRoute);
    } catch (e) {
      showDialog(
          context: context,
          builder: (_) => AlertDialog(
                content: Text(e.toString()),
                actions: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('ok'))
                ],
              ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthController>(context);
    return Scaffold(
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 35.0, vertical: 40.0),
            child: Consumer<AuthController>(
              builder: (context, value, child) =>
               Form(
                key: auth.formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Login',
                        style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(
                      height: 65.0,
                    ),
                    textFormField(
                        suffixicon: null,
                        controller: value.email,         
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.emailAddress,
                        labeltext: 'Email',
                        hinttext: 'Enter your email',
                        radius:10.0 ,
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter your email' : null),
                    const SizedBox(
                      height: 20.0,
                    ),
                    textFormField(
                        suffixicon: IconButton(
                            icon: value.suffixIcon,
                            onPressed: () => value.changeicon()),
                          obscureText: value.ispassword,
                        controller: value.password,
                        textInputAction: TextInputAction.none,
                        textInputType: TextInputType.visiblePassword,
                        labeltext: 'Password',
                        hinttext: 'Enter your password',
                        radius: 10.0,
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter your password' : null),
                    const SizedBox(
                      height: 15.0,
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        child: const Text('Forgot your password ?'),
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(
                      height: 95.0,
                    ),
                    Center(
                      child: Button(
                        width: double.infinity,
                          onpressed: () {
                            if (auth.formkey.currentState!.validate()) {
                              const CircularProgressIndicator();
                              exception(context, auth);
                            }
                          },
                          text: 'Login',
                           ),
                    ),
                    const SizedBox(
                      height: 30.0,
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        child: const Text('Don\'t have an acount ? Resiter'),
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const RegisterPage()));
                        },
                      ),
                    ),
                    const Spacer(),
                   
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
