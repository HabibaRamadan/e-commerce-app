import 'package:ecommerce_app/consts/strings.dart';
import 'package:ecommerce_app/controllers/home_controller.dart';
import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/views/widgets/head-of-list-page.dart';
import 'package:ecommerce_app/views/widgets/productitem-page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final data = Provider.of<ProductController>(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Image.network(
                    "https://i.ibb.co/0p4Gn8kC/DALL-E-2025-03-09-01-27-52-A-stylish-clothing-store-with-a-modern-and-elegant-design-The-storefront.webp ",
                      width: double.infinity,
                      height: size.height*0.3,
                      fit: BoxFit.fill),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: Text(
                      StringOfApp.hometite
                      ,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium!
                          .copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
                    height: size.height*0.01,
                  ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                   SizedBox(
                    height: size.height*0.02,
                  ),
                  HeaderOfList(
                   context: context,
                    describtion: StringOfApp.summerdescribtion,
                    title: StringOfApp.summertitle,
                    onTab: () {},
                  ),
                   SizedBox(
                    height: size.height*0.02,
                  ),
                  SizedBox(
                    height: size.height*0.9,
                    child: Expanded(
                      child: StreamBuilder<List<Product>>(
                          stream: data.ProductStream(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.active) {
                              final sales = snapshot.data?.where((element) => element.discount > 0).toList();
                              final newProdcuts = snapshot.data?.where((element) => element.discount == 0).toList();
                                       
                              if ( sales == []) {
                             return const Align(
                                    alignment: Alignment.center,
                                    child: Text(StringOfApp.nodata));
                              }
                              debugPrint('${sales![1]}');
                              return Column(
                                children: [
                                  SizedBox(
                                    height: size.height*0.4,
                                    child: ListView.builder(
                                      physics: const BouncingScrollPhysics(),
                                      itemCount: sales.length,
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) =>
                                          ProductItem(product: sales[index]),
                                    ),
                                  ),   
                                  
                                 HeaderOfList(
                                   context: context,
                                   describtion: StringOfApp.newdescribtion,
                                    title: StringOfApp.newtite,
                                     onTab: () {},
                                   ),
                                   SizedBox(
                                    height: size.height*0.02,
                                  ), 
                               if ( newProdcuts == [])
                                const Align(
                                      alignment: Alignment.center,
                                      child: Text(StringOfApp.nodata)),
                                   if ( newProdcuts != [])
                                   SizedBox(
                                     height: size.height*0.4,
                                     child: ListView.builder(
                                     physics: const BouncingScrollPhysics(),
                                      itemCount: newProdcuts?.length,
                                      scrollDirection: Axis.horizontal,
                                     shrinkWrap: true,
                                     itemBuilder: (context, index) =>
                                     ProductItem(product: newProdcuts?[index]),
                                     ),
                                   )
                                ],
                              );
                            }
                            return const Center(child: CircularProgressIndicator());
                          }),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
