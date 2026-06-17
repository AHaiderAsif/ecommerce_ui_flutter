import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  final String cardImag;
  final String cardTitle;
  final Color cardColor;
  final int cardPrice;

  const CardWidget({super.key, required this.cardImag, required this.cardTitle, required this.cardColor, required this.cardPrice});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 130,
            width: double.infinity,
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Image.asset('assets/images/$cardImag.png'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(cardTitle,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: TextStyle(fontWeight: FontWeight.w500),

            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Rs $cardPrice'),
          ),

        ],
      ),
    );
  }
}
