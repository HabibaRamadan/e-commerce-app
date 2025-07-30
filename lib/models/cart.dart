
class Cart {
  String name;
  String category;
  String? id;
  String productId;
  int price;
  String imgUrl;
  int ?discount;
  int quantity;
  int? totalprice;
  dynamic color;
  String size;
  String type;

  Cart(
      {required this.name,
      required this.category,
       this.id,
      required this.productId,
      required this.price,
      required this.imgUrl,
      required this.discount,
      required this.quantity , 
      required this.color,
      required this.size,
      required this.type,
      required this.totalprice
         
       });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'price': price,
      'imgUrl': imgUrl,
      'discount': discount,
      'productId':productId,
      'color':color,
      'size':size,
      'quantity':quantity,
      'totalprice':totalprice,
      'type':type
    };
  }

  factory Cart.formMap(Map<String, dynamic> map, String documentId) {
    return Cart(
        id: documentId,
        name: map['name'] as String,
        price: map['price'] as int,
        imgUrl: map['imgUrl'] as String,
        category: map['category'] as String,
        discount: map['discount'] as int,
        color: map['color'] as dynamic,
        size: map['size'] as dynamic,
        type: map['type'] as String, 
        productId: map['productId']  as String ,
        quantity: map['quantity'] as int,
        totalprice: map['totalprice'] as int          
        );
  }
}
