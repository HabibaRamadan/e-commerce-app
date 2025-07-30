class Favorite {
  String name;
  String category;
  String? id;
  String productId;
  int price;
  String imgUrl;
  int ?discount;
  dynamic color;
 List<dynamic> size;
  

  Favorite(
      {required this.name,
      required this.category,
       this.id,
      required this.productId,
      required this.price,
      required this.imgUrl,
      required this.discount,
      required this.color,
      required this.size,
         
       });

  Map<String, dynamic> toMap(){
    return {
      'name': name,
      'category': category,
      'price': price,
      'imgUrl': imgUrl,
      'discount': discount,
      'productId':productId,
      'color':color,
      'size':size,
    };
  }

  factory Favorite.formMap(Map<String, dynamic> map, String documentId) {
    return Favorite(
        id: documentId,
        name: map['name'] as String,
        price: map['price'] as int,
        imgUrl: map['imgUrl'] as String,
        category: map['category'] as String,
        discount: map['discount'] as int,
        color: map['color'] as dynamic,
        size: map['size'] as dynamic,
        productId: map['productId']  as String ,
        );
  }
}
