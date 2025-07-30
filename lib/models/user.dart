
class UserModel{
 final String name ;  
 final String email ;
 final  String password ;
 final  String ?img;
 final  String? uid;
   bool? ucolor; 


UserModel({required this.name, required this.email, required this.password, this.img ='', this.uid,  this.ucolor});


factory  UserModel.formMap (Map<String,dynamic>map , String documentId){
return UserModel(
  name: map['name'],
  email: map['email'],
  password: map['password'],
  img: map['img'],
  uid: documentId,
  ucolor: map['ucolor'],
  );
 
 }

toMap(uid,ucolor){
 return {
 'name': name,
 'email': email,
  'img': 'assets/images/download.jpg',
 'uid':uid ?? "",
 'ucolor': ucolor ,
 };
}



}