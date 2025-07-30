import 'package:ecommerce_app/consts/strings.dart';
import 'package:ecommerce_app/controllers/cart-controller.dart';
import 'package:ecommerce_app/controllers/delivery-controller.dart';
import 'package:ecommerce_app/controllers/payment-controller.dart';
import 'package:ecommerce_app/controllers/shippingaddress-controller.dart';
import 'package:ecommerce_app/utilities/router.dart';
import 'package:ecommerce_app/views/pages/checkout-page.dart';
import 'package:ecommerce_app/views/widgets/button-item.dart';
import 'package:ecommerce_app/views/widgets/cart-item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late double totalAmount;

  @override
  void initState() {
    super.initState();
    totalAmount = Provider.of<CartController>(context, listen: false).totalAmount;
  }

  @override
  void didChangeDependencies() async {
    super.didChangeDependencies();
    final cartProducts =
        await Provider.of<CartController>(context,listen: true).getCartData().first;
    cartProducts.fold(0.0, (sum, element) {
      setState(() {
        totalAmount = sum + element.totalprice!.toDouble();
      });
      return totalAmount;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final data = Provider.of<CartController>(context);
    return Scaffold(
      appBar: AppBar(
        title: Center(
            child: Text("My Cart",
                style: Theme.of(context).textTheme.titleMedium!)),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              width: size.width,
              height: size.height * 0.8,
              child: StreamBuilder(
                  stream: data.getCartData(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.active) {
                      if (snapshot.data!.isEmpty || snapshot.data == null) {
                        return const Center(child: Text(StringOfApp.nodata));
                      }
                      final cartdata = snapshot.data;
                      return ListView.builder(
                          shrinkWrap: true,
                          physics: const ScrollPhysics(),
                          itemCount: cartdata?.length,
                          itemBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CartItem(cart: cartdata?[index])));
                    }
                    return const Center(
                        child: CircularProgressIndicator(
                      color: Colors.red,
                    ));
                  }),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Amount',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  Text('$totalAmount')
                ],
              ),
            ),
            SizedBox(
              height: size.height * 0.008,
            ),
            Button(
              onpressed: () {
                navigateTo(
                    context,
                    Provider(
                        create: (context) => DeliveryController(),
                        child: Provider(
                            create: (context) => ShippingAdressController(),
                            child: Provider(create:(context)=>PaymentController(),child: const CheckOutPage()))),
                    root: true);
              },
              text: 'CheckOut',
              width: size.width,
            ),
          ],
        ),
      ),
    );
  }
}
