import 'dart:io';
import 'package:ecommerce_app/services/auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends ChangeNotifier {
  File? profileImage;
  final ImagePicker _picker = ImagePicker();
  bool isLoading = false;
  AuthBase auth = Auth();

  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        profileImage = File(image.path);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }
  }

  Future<void> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        profileImage = File(image.path);
  
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }
  }


Future<void> signOut(context )async {
    try 
    {
       await auth.signOut();
       Navigator.of(context).pop() ;
    }
    catch(e){
       debugPrint(e.toString());
    }
 } 
 

}
