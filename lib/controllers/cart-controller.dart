import 'package:ecommerce_app/models/cart.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/services/firestore.dart';
import 'package:flutter/material.dart';

class CartController with ChangeNotifier {
  CartController();
  final service = FireStoreServices.instance;
  AuthBase auth = Auth();
  dynamic selectedcolor;
  String? size;
  int quantity = 1;
  int? totalprice;
  List<Cart>? items;
  double totalAmount = 0.0;
  Future<void> addCartData(Cart? cart) async {
    try {
      final uid = auth.currentUser!.uid;
      await service.addData(path: 'Users/$uid/cart/', data: cart!.toMap());
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Stream<List<Cart>> getCartData() {
    try {
      final uid = auth.currentUser!.uid;
      return service.collectionStream(
          path: 'Users/$uid/cart/',
          builder: (data, documentsId) => Cart.formMap(data, documentsId));
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  void passCartItems(List<Cart>? cartItems) {
    if (cartItems != null) {
      items = cartItems;
    }
  }

  Future<void> upDataCart(
    int quantity,
    int price,
    String documentId,
  ) async {
    try {
      final uid = auth.currentUser!.uid;
      totalprice = quantity * price;

      await service.updateData(
          path: 'Users/$uid/cart/$documentId',
          data: {'quantity': quantity, 'totalprice': totalprice});
      debugPrint('price is $price');
      notifyListeners();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> deleteCartData(String documentId) async {
    try {
      final uid = auth.currentUser!.uid;
      await service.deleteData(path: 'Users/$uid/cart/$documentId');
     notifyListeners();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  changeSizeValues(String? value) {
    size = value;
    notifyListeners();
  }

  pickColor(dynamic color) {
    selectedcolor = color;
    notifyListeners();
  }
}
