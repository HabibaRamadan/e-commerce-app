import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/services/firestore.dart';

class ProductController {
  final service = FireStoreServices.instance;

  Stream<List<Product>> ProductStream() {
    return service.collectionStream(
      path: 'Products',
      builder: (data, documentId) => Product.formMap(data, documentId),
    );
  }

 

  getProduct(String id) {}
}
/*final frence = await db
        .collection(path)
        .where(
          'type',
          isEqualTo: type,
        )
        .get();
    return refrence.docs.map((snap) => builder(snap.data(), snap.id)).toList()*/