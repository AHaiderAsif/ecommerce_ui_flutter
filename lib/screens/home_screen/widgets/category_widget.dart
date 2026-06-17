import 'package:flutter/material.dart';

class CategoryWidget extends StatelessWidget {
  final String catImage;
  final String catTitle;
  final Color color ;

  const CategoryWidget({super.key ,required this.catImage, required this.catTitle, required this.color});

  @override
  Widget build(BuildContext context) {
    return   Column(
      spacing: 5,
      children: [
        Container(
            height: 70,
            width: 70,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Image.asset('assets/icons/$catImage.png', color: Colors.white,)
        ),
        Text(catTitle)
      ],
    );
  }
}
