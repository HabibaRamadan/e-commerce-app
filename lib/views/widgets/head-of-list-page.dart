import 'package:flutter/material.dart';

// ignore: must_be_immutable
class HeaderOfList extends StatelessWidget {
  BuildContext context; 
     String title;
     String describtion;
    VoidCallback? onTab;

 HeaderOfList({
   required this.title,
   required this.describtion,
    required this.context,
    this.onTab,
    super.key});
  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            InkWell(
              onTap: onTab,
              child: Text(
                'View All',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium!
                    .copyWith(color: Colors.black),
              ),
            ),
          ],
        ),
        Text(
          describtion,
          style: Theme.of(context)
              .textTheme
              .titleMedium!
              .copyWith(color: Colors.grey),
        ),
      ],
    );  
  }
}
