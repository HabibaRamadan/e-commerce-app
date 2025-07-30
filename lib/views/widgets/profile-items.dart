import 'package:flutter/material.dart';

class profileItems extends StatelessWidget{
  const profileItems({super.key});

  @override
  Widget build(BuildContext context) {
   return  Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('My Orders',style: Theme.of(context).textTheme.titleMedium,),
      const Text('Already have 12 orders'),
     const Divider(),
      Text('Shipping Address',style: Theme.of(context).textTheme.titleMedium,),
      const Text('3 addresses'),
     const Divider(),   
      Text('Payment Methods',style: Theme.of(context).textTheme.titleMedium,),
      const Text('VISA **** **** **** 3947'),
     const Divider(),
      Text('Promocodes',style: Theme.of(context).textTheme.titleMedium ,),
      const Text('You have special promocodes'),
     const  Divider(),
      Text('My Reviews',style: Theme.of(context).textTheme.titleMedium ,),
      const Text('Reviews for 4 items'),
     const Divider(),
      Text('Settings', style: Theme.of(context).textTheme.titleMedium,),
      const Text('Notifications, password'),
    ],
   ) ;
  }


}