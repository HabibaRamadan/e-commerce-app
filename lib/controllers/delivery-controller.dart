import 'package:ecommerce_app/models/delivery.dart';
import 'package:ecommerce_app/services/firestore.dart';

class DeliveryController{

  final service = FireStoreServices.instance;
 Future<List<DeliveryModel>>? getDeliveryMethods() {
    return service.collectionFuture(path: 'Deliverymethod/', 
    builder: (data, documentsId) => DeliveryModel.fromMap(data!, documentsId)
    
    );
  }
    
 



}
