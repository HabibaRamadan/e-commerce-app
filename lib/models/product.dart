class Product {
  final String? name;
  final String? category;
  final String? id;
  final String? price;
  final String? imgUrl;
  final String? des;
  final int discount;
  final int rate;
  final List<dynamic>? colors;
  final List<dynamic>? sizes;
  final String ?type ;


  Product({
    required this.name,
    required this.category ,
    required this.id,
    required this.price,
    required this.imgUrl,
    required this.discount,
    required this.rate,
    required this.des,
    required this .colors,
    required this.sizes,
   required this.type
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'imgUrl': imgUrl,
      'discount': discount,
      'rate': rate
    };
  }

  factory Product.formMap(Map<String, dynamic> map, String documentId){
    return Product(
      id: documentId,
      name: map['name'] as String ,
      price: map['price']as String ,
      imgUrl: map['imgUrl']as String ,
      category: map['category']as String ,
      discount: map['discount']as int,
      rate: map['rate']as int,
      des: map['des']as String ,
      colors: map['colors']as List<dynamic>,
      sizes: map['size']as List<dynamic>,
      type: map['type']as String
    );
  }

  
}
