class DeliveryModel {
  final String? imgUrl;
  final String? name;
  final String? days;
  final int? price;
  final String? id;

  DeliveryModel({ this.days, this.id, this.imgUrl, this.name, this.price});

  factory DeliveryModel.fromMap(Map<String,dynamic> map,String documentId ) {
    return DeliveryModel(
     id: documentId,
     imgUrl: map['imgUrl'],
     name: map['name'],
     days: map['days'],
     price: map['price']

    );
  }

 
}
