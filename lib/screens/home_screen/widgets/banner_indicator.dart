import 'package:flutter/material.dart';

class BannerIndicator extends StatelessWidget {
  final int itemCount;
  final int currIndex;

  const BannerIndicator({super.key, required this.itemCount, required this.currIndex});

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(itemCount, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 10,
          width: currIndex == index ? 20 : 10,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: currIndex == index ? Colors.black87 : Colors.grey.shade400
          ),
        );
      }),
    );
  }
}
