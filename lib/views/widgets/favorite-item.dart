import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/controllers/favorite-controller.dart';
import 'package:ecommerce_app/models/favorite.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class FavoriteItem extends StatelessWidget {
  FavoriteItem({super.key, required this.favoriteProduct});
  Favorite? favoriteProduct;

  @override
  Widget build(BuildContext context) {
    final favorite = Provider.of<FavoriteController>(context);
    return Card(
      child: SizedBox(
        width: double.infinity,
        height: 100,
        child: Row(
          children: [
            Stack(alignment: Alignment.bottomCenter, children: [
              SizedBox(
                height: 130,
                width: 100,
                child: CachedNetworkImage(
                  fadeOutCurve: Curves.bounceIn,
                  fit: BoxFit.fill,
                  imageUrl: favoriteProduct?.imgUrl ?? "",
                  imageBuilder: (context, imageProvider) =>
                      Image(
                          fit: BoxFit.fill,
                          image: imageProvider),
                  errorWidget: (context, url, error) {
                    debugPrint(error.toString());
                    return const Center(
                        child: CircularProgressIndicator(
                      color: Colors.grey,
                    ));
                  },
                ),
              ),
              if (favoriteProduct?.discount != 0)
                Container(
                  width: 95,
                  height: 18,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.vertical(top: Radius.zero),
                      color: Colors.red),
                  child: Center(
                      child: Text("${favoriteProduct?.discount}% off")),
                )
            ]),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      favoriteProduct?.name ?? "",
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall!
                          .copyWith(color: Colors.black,fontSize: 16.0),
                    ),
                    Text(favoriteProduct?.category ?? "",
                        style: Theme.of(context).textTheme.bodyMedium!),
                    Text(
                      '\$${favoriteProduct?.price}',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(color: Colors.grey[500],fontSize:15.0),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () {
                  favorite.deleteFavoriteProduct(
                      favoriteProduct?.id ?? "", favoriteProduct!.productId);
                },
                icon: const Icon(Icons.cancel_rounded),
                iconSize: 28.0,
              ),
            )
          ],
        ),
      ),
    );
  }
}
