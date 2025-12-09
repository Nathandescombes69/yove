import 'package:flutter/material.dart';
import 'package:yove/presentation/core/styles/styles.dart';

class StarRating extends StatelessWidget {
  final double rating; // entre 0 et 5
  final double size;
  final Color filledColor;
  final Color emptyColor;

  const StarRating({
    super.key,
    required this.rating,
    this.size = 24,
    this.filledColor = kPrimary,
    this.emptyColor = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        double starValue = index + 1;

        if (rating >= starValue) {
          // Étoile pleine
          return Icon(Icons.star, size: size, color: filledColor);
        } else if (rating + 1 > starValue && rating < starValue) {
          // Étoile partielle -> Stack + ClipRect
          double percentage = rating - index; // ex: 4.2 - 4 = 0.2
          return Stack(
            children: [
              Icon(Icons.star_border, size: size, color: kPrimary),
              ClipRect(
                clipper: _PartialClipper(percentage),
                child: Icon(Icons.star, size: size, color: filledColor),
              ),
            ],
          );
        } else {
          // Étoile vide
          return Icon(Icons.star_border, size: size, color: kPrimary);
        }
      }),
    );
  }
}

class _PartialClipper extends CustomClipper<Rect> {
  final double fillPercent; // 0.0 à 1.0

  _PartialClipper(this.fillPercent);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width * fillPercent, size.height);
  }

  @override
  bool shouldReclip(covariant _PartialClipper oldClipper) {
    return oldClipper.fillPercent != fillPercent;
  }
}
