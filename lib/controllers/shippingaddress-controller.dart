import 'package:ecommerce_app/models/shipping-address.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/services/firestore.dart';
import 'package:flutter/material.dart';

class ShippingAdressController {
  final service = FireStoreServices.instance;
  AuthBase auth = Auth();
  final name = TextEditingController();
  final address = TextEditingController();
  final city = TextEditingController();
  final country = TextEditingController();
  final state = TextEditingController();
  final zipcode = TextEditingController();
  final focusNode = FocusNode();
  final formkey = GlobalKey<FormState>();


  Future<List<ShippingAddress>?> getShippingAddress() {
          final uid = auth.currentUser!.uid;
    return service.collectionFuture(
        path: 'Users/$uid/shippingaddress/',
        builder: (data, documentId) =>
            ShippingAddress.fromMap(data!, documentId));
  }

  Future<void> addShippingAddress(ShippingAddress shippingModel) async {
    final uid = auth.currentUser!.uid;
    return await service.addData(
        path: 'Users/$uid/shippingaddress/', data: shippingModel.toMap());
  }
}
