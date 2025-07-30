import 'package:ecommerce_app/consts/strings.dart';
import 'package:ecommerce_app/controllers/favorite-controller.dart';
import 'package:ecommerce_app/views/widgets/favorite-item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorite = Provider.of<FavoriteController>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Favorite'),
      ),
      body: SingleChildScrollView(
        child: StreamBuilder(
            stream: favorite.getFavoriteProducts(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.active) {
                if (snapshot.data == null) {
                  return const Text(StringOfApp.nodata);
                } else {
                  final favoriteProducts = snapshot.data;
                  return Column(
                    children: [
                      ListView.builder(
                         shrinkWrap: true,
                         physics: const ScrollPhysics(),
                          itemCount: favoriteProducts?.length,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: FavoriteItem(
                                favoriteProduct: favoriteProducts?[index]),
                          )),
                    ],
                  );
                }
              }
              return const Center(child: CircularProgressIndicator());
            }),
      ),
    );
  }
}
