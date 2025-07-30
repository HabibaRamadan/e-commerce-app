import 'package:ecommerce_app/controllers/cart-controller.dart';
import 'package:ecommerce_app/controllers/delivery-controller.dart';
import 'package:ecommerce_app/controllers/payment-controller.dart';
import 'package:ecommerce_app/controllers/shippingaddress-controller.dart';
import 'package:ecommerce_app/models/delivery.dart';
import 'package:ecommerce_app/utilities/router.dart';
import 'package:ecommerce_app/views/pages/addshippingaddress.dart';
import 'package:ecommerce_app/views/pages/payment-page.dart';
import 'package:ecommerce_app/views/widgets/button-item.dart';
import 'package:ecommerce_app/views/widgets/checkout-item.dart';
import 'package:ecommerce_app/views/widgets/deliverymethod-item.dart';
import 'package:ecommerce_app/views/widgets/paymentmethod-item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CheckOutPage extends StatelessWidget {
  const CheckOutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final delivery = Provider.of<DeliveryController>(context).getDeliveryMethods();
    final shipping = Provider.of<ShippingAdressController>(context);
    final totalAmount =Provider.of<CartController>(context).totalAmount;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Checkout'),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              'Shipping address',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(
              height: size.height * 0.02,
            ),
           FutureBuilder(
                future: shipping.getShippingAddress(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    if (snapshot.data == null) {
                      return SizedBox(
                        height: size.height * 0.19,
                        width: size.width,
                        child: Card(
                          color: Colors.white,
                          child: Center(
                            child: InkWell(
                              onTap: () => navigateTo(
                                  context,
                                  Provider(
                                      create: (context) =>
                                          ShippingAdressController(),
                                      child: const AddShippingAddress())),
                              child: Text(
                                'Add Your Address ',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium!
                                    .copyWith(color: Colors.redAccent),
                              ),
                            ),
                          ),
                        ),
                      );
                    } else {
                      final shipping = snapshot.data;
                      return CheckOutItem(shipping: shipping!.first);
                    }
                  }
                  return const Center(
                    child: CircularProgressIndicator.adaptive(),
                  );
                }),
            SizedBox(
              height: size.height * 0.04,
            ),
                SizedBox(
                  height: size.height*0.2,
                  child: const PaymentMethodItem()),
               
            Text(
              'Delivery method',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(
              height: size.height * 0.01,
            ),
            FutureBuilder<List<DeliveryModel>?>(
              future: delivery,
              builder: (context, snapshot) {
                return SizedBox(
                  height: size.height*0.2,
                  width: size.width,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,                       
                    children:snapshot.data!.map((e) => Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: DeliveryMethod(
                        model: e,
                      ),
                    ),).toList()
                  ),
                );
              }
            ),
            SizedBox(height: size.height*0.04,),
             Column(children: [
                Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('order',style: Theme.of(context).textTheme.labelMedium!.copyWith(fontSize: 18)),
               const Text( '10\$ ')
                ],
              ),
              const Divider(),
                Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,   
                children: [
                  Text(
                    'Delivery',style: Theme.of(context).textTheme.labelMedium!.copyWith(fontSize: 18)
                  ),
                const  Text('15\$')
                ],
              ) ,const Divider(),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                children: [
                  Text('Summary',style: Theme.of(context).textTheme.labelMedium!.copyWith(fontSize: 18) ),
                const  Text('`140\$'), 
                ],
              ),
           SizedBox(height: size.height*0.05,),
             Consumer<PaymentController>(
              builder: (context, value, child) => 
                Button(
                 onpressed: () {
                 value.makePayment(100.0, );

                  navigateTo(context, Provider(create: (context) => PaymentController(), child: const PaymentScreen())
                  ,argu: totalAmount
                  );
                 },
                 text: 'pay',
                 width: size.width,
               ),
             )],)
          ]),
        ),
      ),
    );
  }
}
