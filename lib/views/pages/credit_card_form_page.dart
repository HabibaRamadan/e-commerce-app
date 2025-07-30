import 'package:ecommerce_app/controllers/payment-controller.dart';
import 'package:ecommerce_app/controllers/paymentmethods-controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/credit_card_brand.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:provider/provider.dart';

class CreditCardFormPage extends StatelessWidget {
  const CreditCardFormPage({super.key});

  @override
  Widget build(BuildContext context) {
void showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: Theme.of(context).textTheme.labelSmall),
        backgroundColor: color,
        duration: const Duration(seconds: 4),
      ),
    );
  }


    return Scaffold(
      appBar: AppBar(
        title: const Text('pay by Card'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Consumer<PaymentMethodsController>(
        builder: (context, payment, child) => 
         Column(
          children: [
            CreditCardWidget(
              cardBgColor: Colors.black,
              cardNumber:  payment. cardNumber,
              expiryDate: payment. expiryDate,
              cardHolderName: payment.cardHolderName,
              cvvCode:payment. cvvCode,
              showBackView:payment. isCvvFocused,
           onCreditCardWidgetChange: (CreditCardBrand brand) {
           
  },        ),

            Expanded(
              child: SingleChildScrollView(
                child: CreditCardForm(
                  formKey:payment.formKey,
                  cardNumber: payment. cardNumber,
                  expiryDate:payment. expiryDate,
                  cardHolderName:payment. cardHolderName,
                  cardHolderDecoration: const InputDecoration(
                    labelText: 'Card Holder Name',
                    hintText: 'Enter name as written on card',
                  ),
                  cvvCode:payment.cvvCode,
                  onCreditCardModelChange: payment.onCreditCardModelChange,
                  themeColor: Colors.red,
                ),
              ),
            ),
            Consumer<PaymentController>(
              builder: (context, value, child) => 
               Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    minimumSize: const Size.fromHeight(50),
                  ),
                  onPressed: () {
                    if (payment.formKey.currentState!.validate()) {
              
                      
                      if(value.token != null){
                      if (value.paymentSuccess == true) {
                            showSnackBar("Payment Successful!", Colors.green);
                       } else {
                          showSnackBar("Payment Failed!", Colors.red);
                           }

                     showSnackBar("Card Tokenization Failed!", Colors.red);
                      }
                      Navigator.pop(context);
                    }
                  },
                  child:  Text(
                    'Confirm Payment',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
