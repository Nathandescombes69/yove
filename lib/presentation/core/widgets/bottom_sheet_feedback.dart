import 'package:flutter/material.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';
import 'package:yove/presentation/core/widgets/star_rating_feedback.dart';

class BottomSheetFeedback extends StatefulWidget {
  final Function(String, double) onSubmit;

  const BottomSheetFeedback({
    super.key,
    required this.onSubmit,
  });

  @override
  State<BottomSheetFeedback> createState() => _BottomSheetFeedbackState();
}

class _BottomSheetFeedbackState extends State<BottomSheetFeedback> {
  TextEditingController writtenFeedbackController = TextEditingController();
  double artistRating = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Donnez votre avis",
            style: kTitleStyle,
          ),
          SizedBox(height: 15),
          StarRatingFeedback(
            rating: artistRating,
            onRatingChanged: (rate) {
              setState(() {
                artistRating = rate;
              });
            },
          ),
          SizedBox(height: 15),
          NTextFormField(
            placeholder: "Ecrivez votre avis",
            textInputType: TextInputType.multiline,
            textEditingController: writtenFeedbackController,
            minLine: 3,
          ),
          SizedBox(height: 15),
          NButton(
              backgroundColor: kPrimary,
              titleText: "Valider",
              onPressed: () {
                widget.onSubmit(writtenFeedbackController.text, artistRating);
              })
        ],
      ),
    );
  }
}
