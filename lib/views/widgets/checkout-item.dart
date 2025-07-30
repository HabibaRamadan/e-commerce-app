import 'package:ecommerce_app/models/shipping-address.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CheckOutItem extends StatelessWidget {
   CheckOutItem({super.key,required this.shipping});
  ShippingAddress shipping;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Card(
      color: Colors.white,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.0),
        child: SizedBox(
          width: size.width,
          height: size.height * 0.19,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 15.0, horizontal: 19.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(shipping.name??"",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium!
                              .copyWith(
                                  fontWeight: FontWeight.bold, fontSize: 18)),
                      InkWell(
                        onTap: () {},
                        child: Text('Change',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(color: Colors.redAccent)),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  Text(shipping.address??'',
                      style: Theme.of(context).textTheme.titleMedium!),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  Text('${shipping.state}  , ${shipping.country}',
                      style: Theme.of(context).textTheme.titleMedium!),
                ]),
          ),
        ),
      ),
    );
  }
}
