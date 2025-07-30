import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/controllers/favorite-controller.dart';
import 'package:ecommerce_app/models/favorite.dart';
import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/utilities/router.dart';
import 'package:ecommerce_app/views/pages/product-details-page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

// ignore: must_be_immutable
class ProductItem extends StatelessWidget {
  ProductItem({super.key, required this.product});
  Product? product;

  @override
  Widget build(BuildContext context) {
    final favorite = Provider.of<FavoriteController>(context);
    return GestureDetector(
      onTap: () {
        navigateTo(
            context,
            ProductDetails(
              product: product!,
            ),
            root: true);
      },
      child: SizedBox(
        height: 160,
        child: DecoratedBox(
            decoration: const BoxDecoration(),
            child: Row(
              children: [Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.topLeft,
                    children: [
                      ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child: SizedBox(
                            height: 200,
                            child: CachedNetworkImage(
                                // maxWidthDiskCache: 800,
                                //maxHeightDiskCache: 800,
                                imageUrl: product!.imgUrl ?? "",
                                imageBuilder: (context, imageProvider) => SizedBox(
                                    height: 170,
                                    width: 160,
                                    child: Image(
                                      image: imageProvider,
                                      fit: BoxFit.cover,
                                    )),
                                placeholder: (context, url) => Shimmer.fromColors(
                                    baseColor: Colors.grey,
                                    highlightColor: Colors.white,
                                    child: Container(
                                      height: 160,
                                      width: 180,
                                      color: Colors.grey,
                                    )),
                                errorWidget: (context, url, error) =>
                                    const Icon(Icons.error)),
                          )),
                      if (product?.discount != 0)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Container(
                            width: 40,
                            height: 25,
                            decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(16.0)),
                            child: Center(
                                child: Text(
                              '${product?.discount}%',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(color: Colors.white),
                            )),
                          ),
                        ),
                      Positioned(
                        bottom: 0.4,
                        right: 2.0,
                        child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          CircleAvatar(
                              backgroundColor: Colors.white,
                              child: InkWell(
                                onTap: () =>
                                 favorite.ids.contains(product!.id)?
                                    favorite.deleteFavoriteProduct(
                                        product?.id ?? "", product?.id ?? ""):
                                    favorite.addFavoriteProducts(
                                        Favorite(
                                            name: product?.name ?? '',
                                            category: product?.category ?? '',
                                            productId: product?.id ?? '',
                                            price: int.parse(product!.price!),
                                            imgUrl: product?.imgUrl ?? '',
                                            discount: product?.discount,
                                            color: product?.colors,
                                            size: product!.sizes!),
                                       id: product?.id ?? ''),
                                child: favorite.ids.contains(product!.id??'')
                                    ? const Icon(
                                        Icons.favorite,
                                        color: Colors.redAccent,
                                      ):
                                    const Icon(Icons.favorite,color: Colors.grey,)
                                     ,
                              ))
                        ]),
                      ),  
                    ],
                  ),
                  
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    product?.category ?? "",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.grey),
                  ),
                  Text(
                    product?.name ?? "",
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(color: Colors.black),
                  ),
                  Text(
                    '${product?.price}\$',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: Colors.grey),
                  ),
                ],
              ),
            const  SizedBox(width: 10.0,)
              ]
            )),
      ),
    );
  }
}
