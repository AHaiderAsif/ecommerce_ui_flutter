import 'package:flutter/material.dart';

class BannerWidget extends StatelessWidget {
  final String img;
  const BannerWidget({super.key, required this.img});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
              image: AssetImage(img),
              fit: BoxFit.cover
          )
      ),
    );
  }
}