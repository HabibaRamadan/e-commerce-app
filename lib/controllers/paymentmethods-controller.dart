import 'package:ecommerce_app/services/auth.dart';
import 'package:ecommerce_app/services/firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/credit_card_model.dart';

class PaymentMethodsController {
  AuthBase auth = Auth();
  final service = FireStoreServices.instance;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;

  Future<void> savePaymentMethod() async {
    final uid=  auth.currentUser!.uid;
    await service.addData(path:'Users/$uid/paymentmethods' ,data: {
      'cardNumber': cardNumber,
      'expiryDate': expiryDate,
      'cardHolderName': cardHolderName,
      'cvvCode': cvvCode,

    });
    }
   void onCreditCardModelChange(CreditCardModel creditCardModel) {
    cardNumber = creditCardModel.cardNumber;
    expiryDate = creditCardModel.expiryDate;
    cardHolderName = creditCardModel.cardHolderName;
    cvvCode = creditCardModel.cvvCode;
    isCvvFocused = creditCardModel.isCvvFocused;
  } 
  }

