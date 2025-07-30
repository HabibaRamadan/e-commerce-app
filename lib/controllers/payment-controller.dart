
import 'package:ecommerce_app/consts/api.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
class PaymentController {
 static SharedPreferences ? prefs; 
 static late Dio dio ;
 String? token ;
 bool? paymentSuccess;
 static initDio(){
   dio = Dio(BaseOptions(
  baseUrl: ApiConstants.baseUrl,
  headers: ApiConstants.getHeaders(),
  receiveDataWhenStatusError: true
));
    }
Future<String>getToken()async{
  try{
 final  response = await dio.post(
   ApiConstants.getToken,
   data:{
      'api_key': ApiConstants.apiKey,
    },
    );
if (response.statusCode == 201){
  debugPrint(response.data.toString());
  String token = response.data['token'];
    debugPrint(token);
     prefs?.setString('token', token); 
  return response.data['token'];
  
 }
    throw Exception( 'status code is ${response.statusCode}.....Failed to get token');

  } catch(e){
    throw Exception(e.toString());
  }

} 
Future<int?>getOrderId( String authtoken, double amount)async{
 try{ 
 final response = await dio.post(
    ApiConstants.createOrder,
    data: {
      'auth_token': authtoken,
      'amount_cents': getamount(amount),
      'currency': 'EGP',
      'delivery needed': 'false',
      'items': []
    });
   if (response.statusCode == 201){
     debugPrint(response.data['id'].toString());
     prefs?.setInt('orderId', response.data['id']);
     return response.data['id'];
   }
    throw Exception('Failed to get order id');
 }catch(e){
   throw Exception(e.toString());
 }

}
 
Future<String?>getPaymentKey(double amount,String authToken,int orderId )async{
  try{

    final response = await dio.post(
      ApiConstants.getpaymentKey,
      data: {
        'auth_token': authToken,
        'amount_cents': getamount(amount),
        'currency': 'EGP',
        'order_id': orderId,
        "expiration": 3600,
         "integration_id": ApiConstants.integrationId,
          "billing_data": {
          "first_name": "NA",
          "last_name": "NA",
          "email": "NA",
          "phone_number": "NA",
          "apartment": "NA",
          "floor": "NA",
          "street": "NA",
          "building": "NA",
          "shipping_method": "NA",
          "postal_code": "NA",
          "city": "Cairo",
          "country": "EG",
          "state": "NA"
          }

      });
      if (response.statusCode == 201){
        debugPrint(response.data['token']);
        ApiConstants.paymentKey = response.data['token'];
        prefs?.setString('paymentKey', response.data['token']);
        return response.data['token'];
      
      }
      throw Exception('Failed to get payment key');
  }catch(e){
    throw Exception(e.toString());
  }
} 

Future<String?> tokenizeCard(String authToken, String expiryMonth, String expiryYear,
 {required String cardNumber,required String cardHolder,
 required String cvv}) async {
    try{
    final response = await dio.post(
      ApiConstants.tokenization,
      options: Options(
        headers: {
          'Authorization':'Bearer $authToken ' ,
        }
        ),
      data: {
       'payment_token':prefs?.getString('paymentKey'),
        "card_number": cardNumber.replaceAll(" ", ""),
        "card_holdername": cardHolder,
        "card_expiry_mm": expiryMonth,
        "card_expiry_yy": expiryYear,
        "card_cvv": cvv,
        'merchant_order_id': '1027292',
      },
    );
    if (response.statusCode == 201) {
    token= response.data['token']; 
    prefs?.setString('cardtoken', token!);
    debugPrint(response.data['token']);
      return token;
    }
    throw Exception( 'Failed to tokenize card status code is ${response.statusCode}');
    }catch(e){
      throw Exception(e.toString());
    }

 }

 Future<void> makePayment( double amount,
 ) async { 
    String authToken = await getToken();
    int? orderId = await getOrderId(authToken,amount); // 100 EGP
    if (orderId != null) {
      await getPaymentKey(amount,authToken,orderId);
    }
    
  }

Future<bool?> processPayment() async {
  final response = await dio.post(
    "https://accept.paymob.com/api/acceptance/payments/pay",    
    data: jsonEncode({
      "source": {
        "identifier": token,
        "subtype": "TOKEN"
      },
      "payment_token": prefs?.getString('paymentKey'),
    }),
  );

  if (response.statusCode == 201) {
    paymentSuccess = await   jsonDecode(response.data)["success"] == true;
    return  paymentSuccess;
  }
  return false;
}




String getamount(double amount){
       return (amount*100).toString();

     }





  // تنفيذ عملية الدفع
 /* Future<void> makePayment({
    required double amount,
    required String currency,
  }) async {
    try {
      // 1. إنشاء intent للدفع
      final clientSecret = await _createPaymentIntent(amount, currency);

      // 3. عرض نموذج الدفع
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'e-commerce app by habiba ',
        ), 
      );

      // 4. عرض نموذج الدفع للمستخدم
      await Stripe.instance.presentPaymentSheet(); 
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<String?> _createPaymentIntent(
      double amount, String currency) async {
    try {
    final response = await Dio().post(
      ApiConstants.baseUrl,       
      data: {
        'amount': getamount(amount),
        'currency': currency,
      },
      options: Options(
        contentType: Headers.formUrlEncodedContentType,      
        headers: ApiConstants.getHeaders(),
      ),
    );

    if (response.statusCode == 200) {
      return response.data['client_secret'];
    }
    throw Exception('Failed to create payment intent');

    } catch (e) {
      throw Exception(e.toString());
    }
  }
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  */
}