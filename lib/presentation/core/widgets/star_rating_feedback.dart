import 'package:flutter/material.dart';

class StarRatingFeedback extends StatelessWidget {
  final double rating; // ex: 3.5
  final void Function(double) onRatingChanged;
  final double size;

  const StarRatingFeedback({
    super.key,
    required this.rating,
    required this.onRatingChanged,
    this.size = 32,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starIndex = index + 1;
        IconData icon;

        if (rating >= starIndex) {
          icon = Icons.star; // étoile pleine
        } else if (rating >= starIndex - 0.5) {
          icon = Icons.star_half; // demi-étoile
        } else {
          icon = Icons.star_border; // étoile vide
        }

        return GestureDetector(
          onTapDown: (details) {
            final dx = details.localPosition.dx;

            if (dx <= size / 2) {
              onRatingChanged(index + 0.5);
            } else {
              onRatingChanged(index + 1);
            }
          },
          child: Icon(icon, size: size, color: Colors.amber),
        );
      }),
    );
  }
}
