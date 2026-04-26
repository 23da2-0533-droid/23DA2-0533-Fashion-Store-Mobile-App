import 'package:flutter/material.dart';

String formatCurrency(double amount) {
  return '\$${amount.toStringAsFixed(2)}';
}

String formatPriceWithDiscount(double price, double discount) {
  final discountedPrice = price * (1 - discount / 100);
  return formatCurrency(discountedPrice);
}

Widget buildPriceDisplay({
  required double price,
  double? discount,
  TextStyle? style,
  bool showDiscount = true,
}) {
  final hasDiscount = discount != null && discount > 0;
  final finalPrice = hasDiscount ? price * (1 - discount / 100) : price;
  
  return Row(
    children: [
      Text(
        formatCurrency(finalPrice),
        style: style ?? const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
      if (hasDiscount && showDiscount) ...[
        const SizedBox(width: 8),
        Text(
          formatCurrency(price),
          style: const TextStyle(
            fontSize: 14,
            decoration: TextDecoration.lineThrough,
            color: Colors.grey,
          ),
        ),
        const SizedBox(width: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            '${discount?.toInt()}% OFF',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ],
  );
}
