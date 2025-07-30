import 'package:ecommerce_app/controllers/cart-controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class DropDown extends StatelessWidget {
  List sizes;
  DropDown({super.key, required this.sizes});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cart = Provider.of<CartController>(context);
    return SizedBox(
      width: size.width * 0.4,
      child: DropdownButtonFormField<String>(
          decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10.0),
              hintText: 'size',
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.black),
                borderRadius: BorderRadius.circular(15),
              ),
                disabledBorder:  OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.black),
                borderRadius: BorderRadius.circular(15),
              ),
              focusedBorder:  OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.black),
                borderRadius: BorderRadius.circular(15),
              ),
              ),
          items: sizes
              .map((item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                  ))
              .toList(),
          value: cart.size,
          onChanged: (String? value) {
            cart.changeSizeValues(value);
          }),
    );
  }
}
