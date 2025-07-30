class ShippingAddress {
  String? name;
  String? address;
  String? country;
  String? state;
  String? id;
  String? city;
  String? zipcode;

  ShippingAddress(
      {required this.address,
      required this.city,
      required this.country,
      this.id,
      required this.name,
      required this.state,
      required this.zipcode});

  factory ShippingAddress.fromMap(Map<String, dynamic> map, String documentId) {
    return ShippingAddress(
        address: map['address'],
        city: map['city'],
        country: map['country'],
        id: documentId,
        name: map['name'],
        state: map['state'],
        zipcode: map['zipcode']);
  }

  Map<String, dynamic> toMap() {
    return {
    'name':name,
    'address':address,
    'city':city,
    'country':country,
    'state':state,
    'zipcode':zipcode



    };
  }
}
