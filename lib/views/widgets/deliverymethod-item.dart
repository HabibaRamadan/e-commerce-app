import 'package:ecommerce_app/models/delivery.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class DeliveryMethod extends StatelessWidget {
  DeliveryMethod({super.key, required this.model});
  DeliveryModel? model;
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Image.network(
            model!.imgUrl ?? '',
            height: 90,
            width: 115,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text("${model?.days ?? ""} days"),
          ),
        ],
      ),
    );
  }
}
