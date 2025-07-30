import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/controllers/cart-controller.dart';
import 'package:ecommerce_app/controllers/favorite-controller.dart';
import 'package:ecommerce_app/models/cart.dart';
import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/utilities/router.dart';
import 'package:ecommerce_app/views/pages/cart-page.dart';
import 'package:ecommerce_app/views/widgets/button-item.dart';
import 'package:ecommerce_app/views/widgets/dropdown-page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class ProductDetails extends StatelessWidget {
  ProductDetails({super.key, required this.product});
  Product product;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final favorite = Provider.of<FavoriteController>(context);
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          // backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: Text(
            product.name ?? "",
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(fontStyle: FontStyle.italic, fontSize: 18),
          ),
          elevation: 0.7,
          centerTitle: true,
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: Consumer<CartController>(
          builder: (context, cart, child) => SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: size.height * 0.5,
                  width: size.width,
                  child: CachedNetworkImage(
                    filterQuality: FilterQuality.medium,
                    imageUrl: product.imgUrl ?? "",
                    imageBuilder: (context, imageProvider) => Image(
                      image: imageProvider,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: DropDown(
                    sizes: product.sizes!,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: size.height * 0.11,
                        width: size.width * 0.6,
                        child: ListView.builder(
                            itemCount: product.colors!.length,
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemBuilder: (context, index) => Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: GestureDetector(
                                      onTap: () {
                                        cart.pickColor(
                                            product.colors![index]);
                                      },
                                      child: CircleAvatar(
                                        radius: 20.0,
                                        backgroundColor:
                                            HexColor(product.colors![index]),
                                        child: cart.selectedcolor ==
                                                product.colors![index]
                                            ? const Icon(
                                                Icons.check,
                                                color: Colors.white,
                                              )
                                            : null,
                                      )),
                                )),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: CircleAvatar(
                            backgroundColor: Colors.white,
                              child: Icon(
                                 Icons.favorite,
                                 color: favorite.isFavorite?Colors.red:Colors.grey
                              ),
                          
                            ),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product.category ?? "",
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium!
                            .copyWith(color: Colors.black, fontSize: 18),
                      ),
                      Text(
                        '\$${product.price}',
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .copyWith(color: Colors.black, fontSize: 18),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal:14.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      RatingBar.builder(
                        initialRating: product.rate.toDouble(),
                        minRating: 0,
                        direction: Axis.horizontal,
                        allowHalfRating: true,
                        itemSize: 17,
                        itemCount: 5,
                        itemPadding:
                            const EdgeInsets.symmetric(horizontal: 2.0),
                        itemBuilder: (context, _) => const Icon(
                          Icons.star,
                          color: Colors.amber,
                        ),
                        onRatingUpdate: (rating) {
                          debugPrint(rating.toString());
                        },
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: Text(
                    product.des ?? "",
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge!
                        .copyWith(color: Colors.black),
                  ),
                ),
                SizedBox(height: size.height * 0.09),
                Center(
                  child: Button(
                    onpressed: () {
                      cart.addCartData(Cart(
                        totalprice: int.parse(product.price!),
                        quantity: cart.quantity,
                          name: product.name!,
                          category: product.category!,
                          productId: product.id!,
                          price: int.parse(product.price!),
                          imgUrl: product.imgUrl!,
                          discount: product.discount,
                          color: cart.selectedcolor,
                          size: cart.size!,
                          type: product.type!));
                      const CircularProgressIndicator();
                      navigateTo(context, const CartPage());
                    },
                    text: "Add To Cart",
                    width: size.width * 0.8,
                  ),
                )
              ],
            ),
          ),
        ));
  } /*Text(widget.product.price ??   style: Theme.of(context).textTheme.bodyMedium)*/
}
