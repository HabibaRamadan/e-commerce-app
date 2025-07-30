import 'package:ecommerce_app/models/favorite.dart';
import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/services/firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteController extends ChangeNotifier {
  FavoriteController({ required this.ids}){
    initPrefs();
  }
  
  final service = FireStoreServices.instance;
  late SharedPreferences prefs;
  bool isFavorite = false;
  Set<String> ids;
  AuthBase auth = Auth();

  Future<void> initPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<void> addFavoriteProducts( Favorite favorite, {required String id}) async {
    try {
      await addOrDelete(id);
      final uid = auth.currentUser!.uid;
      await service.addData(
          path: 'Users/$uid/favorite/',
          data: favorite.toMap());
      debugPrint('data added succesfully');
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> deleteFavoriteProduct(String documentId, String id) async {
    try {
      addOrDelete(id);
      final uid = auth.currentUser!.uid;
      await service.deleteData(path: 'Users/$uid/favorite/$documentId');
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Stream<List<Favorite>> getFavoriteProducts() {
    final uid = auth.currentUser!.uid;
    return service.collectionStream(
        path: 'Users/$uid/favorite/',
        builder: (data, documentId) => Favorite.formMap(data, documentId));
  }

  Future<void> addOrDelete(String id) async {
    if (ids.contains(id)) {
      ids.remove(id);
    } else {
      ids.add(id);
    }
    prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favoriteIds', ids.toList());
    notifyListeners();
  }

  toggleFavorite() {
    isFavorite != isFavorite;
    notifyListeners();
  }
}
