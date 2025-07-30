import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/controllers/cart-controller.dart';
import 'package:ecommerce_app/models/cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class CartItem extends StatelessWidget {
  CartItem({super.key, required this.cart});
  Cart? cart;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cartProvider = Provider.of<CartController>(context);
    return Card(   
      child: SizedBox(
        width: double.infinity,
        height: size.height * 0.2,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
                 Stack(alignment: Alignment.bottomCenter, 
                 children: [
                  CachedNetworkImage(
                    fit: BoxFit.fill,
                    imageUrl: cart?.imgUrl ?? "",
                    imageBuilder: (context, imageProvider) =>
                 Container(
                  width: size.width * 0.3,
                  height: size.height * 0.2,
                  decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9.0),
                  border:
                      Border.all(color: Colors.red, style: BorderStyle.solid),
                ),
                child: ClipRRect(
                  borderRadius:const BorderRadius.all(Radius.circular(9.0)),
                  child: Image(image: imageProvider, 
                            ),
                ),
                        ),
                    errorWidget: (context, url, error) {
                      debugPrint(error.toString());
                      return const Center(
                          child: CircularProgressIndicator(
                        color: Colors.grey,
                      ));
                    },
                  ),
                  if (cart?.discount != 0)
                    Container(
                      width: 95,
                      height: 18,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.vertical(top: Radius.zero),
                          color: Colors.red),
                      child: Center(child: Text("${cart?.discount}% off")),
                    )
                ]),
              
              
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    Text(
                      cart?.name ?? "",
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium!
                          .copyWith(color: Colors.black,fontSize: 18),
                    ),
                    Text(
                      '\$${cart?.totalprice}',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(color: Colors.grey[500],fontSize: 16),
                    ),
                     SizedBox(
                      height:size.height*0.02 ,
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                              onPressed: () {
                                cartProvider.deleteCartData(cart!.id ?? "");
                              },
                              icon: const Icon(Icons.delete)),
                           SizedBox(
                            width: size.width*0.02,
                          ),
                          Opacity(
                            opacity: cart?.quantity == 1 ? 0.5 : 1.0,
                            child: IconButton.outlined(
                                onPressed: () {
                                  cart?.quantity == 1
                                      ? null
                                      : cartProvider.upDataCart(
                                          --cart!.quantity,
                                          cart!.price,
                                          cart!.id ?? "");
                                },
                                icon: cart?.quantity == 1
                                    ? Icon(Icons.remove,
                                        color: Colors.grey.withOpacity(0.6))
                                    : Icon(Icons.remove,
                                        color: Colors.grey[600]),
                                      iconSize: 16,
                                        ),
                          ),
                          const SizedBox(
                            width: 9,
                          ),
                          Text(
                            "${cart?.quantity}",
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall!
                                .copyWith(color: Colors.black,fontSize: 15 ),
                          ),
                          const SizedBox(
                            width: 9,
                          ),
                          IconButton.outlined(
                            iconSize: 16,
                              onPressed: () {
                                cartProvider.upDataCart(++cart!.quantity,
                                    cart!.price, cart!.id ?? "");
                              },
                              icon: const Icon(Icons.add)),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ])
          )
        ),
      );
    
  }
}
