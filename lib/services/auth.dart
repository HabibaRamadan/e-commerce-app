import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthBase{

Future <User?> loginWithEmailAndPassword( email,String password);
Future <User?> signUpWithEmailAndPassword( email,String password);
User? get currentUser;
Stream <User?> authStateChanges (); 
 Future <void>signOut();

}

class Auth implements AuthBase{
  
  final _firebaseAuth = FirebaseAuth.instance;
  
  
  @override
  Future<User?> loginWithEmailAndPassword( email,password)async
  {
   final userAuth = await _firebaseAuth .signInWithEmailAndPassword(
      email: email,
       password: password
    );
      return userAuth.user; 
  }

  @override
  Future<User?> signUpWithEmailAndPassword( email, password)async 
  {
   final userAuth = await _firebaseAuth .createUserWithEmailAndPassword(
      email:email,
       password: password
       );
      return userAuth.user;  
    
  }
  
  @override
  Stream<User?> authStateChanges() =>_firebaseAuth.authStateChanges();
  
  @override
 
  User? get currentUser =>_firebaseAuth.currentUser ;
  
  
  @override
  Future<void>signOut() async => await _firebaseAuth.signOut();
  

}