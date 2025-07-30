import 'package:ecommerce_app/controllers/paymentmethods-controller.dart';
import 'package:ecommerce_app/utilities/router.dart';
import 'package:ecommerce_app/views/pages/credit_card_form_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PaymentMethodItem extends StatelessWidget {
  const PaymentMethodItem({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      width: size.width,
      height: size.height * 0.3,
      child: Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Payment',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            InkWell(
              onTap: () {
                navigateTo(context, Provider(create: (context) => PaymentMethodsController(),child: 
                const CreditCardFormPage()));
              },
              child: Text('Change',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium!
                      .copyWith(color: Colors.redAccent)),
            ),
          ],
        ),
        SizedBox(
          height: size.height * 0.01,
        ),
        Row(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(10.0),
                child: Image.asset('assets/images/master-card.png',height: size.height*0.1,
                width: size.width*0.2,
                )),
            SizedBox(
              width: size.width * 0.2,
            ),
            const Text('**** **** ****  2760')
          ],
        ),
      ]),
    );
  }
}
