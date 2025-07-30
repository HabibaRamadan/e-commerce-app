import 'package:ecommerce_app/controllers/shippingaddress-controller.dart';
import 'package:ecommerce_app/models/shipping-address.dart';
import 'package:ecommerce_app/views/widgets/button-item.dart';
import 'package:ecommerce_app/views/widgets/reusable-widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddShippingAddress extends StatelessWidget {
  const AddShippingAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      //resizeToAvoidBottomInset: false,
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Add Shipping Address'),
      ),
      body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 25.0, horizontal: 15.0),
          child: Consumer<ShippingAdressController>(
            builder: (context, shipping, child) => 
              Form(
                key: shipping.formkey,
                child: Column(
                  children: [
                    //SizedBox(height: size.height*0.09,),
                    textFormField(
                        controller: shipping.name,
                        labeltext: 'name',
                        hinttext: 'Enter your name',
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter your name' : null,
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.name,
                        filled: true,
                        filledColor: Colors.white38,
                        radius: 25.0),
                    SizedBox(
                      height: size.height * 0.05,
                    ),
                    textFormField(
                        controller: shipping.address,
                        labeltext: 'address',
                        hinttext: 'Enter your address',
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter your address' : null,
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.streetAddress,
                        filled: true,
                        filledColor: Colors.white38,
                        radius: 25.0),
                    SizedBox(
                      height: size.height * 0.05,
                    ),
                    textFormField(
                        controller: shipping.city,
                        labeltext: 'city',
                        hinttext: 'Enter your city',
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter your city' : null,
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.text,
                        filled: true,
                        filledColor: Colors.white38,
                        radius: 25.0),
                    SizedBox(
                      height: size.height * 0.05,
                    ),
                    textFormField(
                        controller: shipping.country,
                        labeltext: 'country',
                        hinttext: 'Enter your country',
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter your country' : null,
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.text,
                        filled: true,
                        filledColor: Colors.white38,
                        radius: 25.0),
                    SizedBox(
                      height: size.height * 0.05,
                    ),
                    textFormField(
                        controller: shipping.state,
                        labeltext: 'state',
                        hinttext: 'Enter your state',
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter your state' : null,
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.text,
                        filled: true,
                        filledColor: Colors.white38,
                        radius: 25.0),
                    SizedBox(
                      height: size.height * 0.05,
                    ),
                    textFormField(
                        controller: shipping.zipcode,
                        labeltext: 'zipcode',
                        hinttext: 'Enter your zipcode',
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter your zipcode' : null,
                        textInputAction: TextInputAction.next,
                        textInputType: TextInputType.number,
                        filled: true,
                        filledColor: Colors.white38,
                        radius: 25.0),
                    SizedBox(
                      height: size.height * 0.07,
                    ),
                    Button(
                      onpressed: () {
                        if (shipping.formkey.currentState!.validate()) {
                          shipping.addShippingAddress(ShippingAddress(
                            name:shipping.name.text.trim(),
                            address:shipping.address.text.trim() ,
                            city: shipping.city.text.trim(),
                            country:shipping.country.text.trim() ,
                            zipcode: shipping.zipcode.text.trim(),
                            state: shipping.state.text.trim()
                          ));
                          
                         const Center(child:  CircularProgressIndicator(color: Colors.white,));
                        }
                      },
                      text: 'Submit',
                      width: size.width,
                      height: size.height * 0.07,
                    )
                  ],
                )),
          ),
        ),
      ),
    );
  }
}
