import 'package:flutter/material.dart';
import 'package:yove/domain/feature/appointment_feedback/entities/appointment_feedback.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';
import 'package:yove/presentation/core/widgets/star_rating.dart';

class FeedbackWidget extends StatelessWidget {
  final AppointmentFeedback appointmentFeedback;

  const FeedbackWidget({
    super.key,
    required this.appointmentFeedback,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(
                          appointmentFeedback.client?.profilePicture ?? "")),
                  color: Colors.grey,
                  shape: BoxShape.circle,
                ),
                margin: EdgeInsets.only(right: 10),
              ),
              SizedBox(
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    appointmentFeedback.client?.firstName ?? "",
                    style: kTitleTwoStyle.copyWith(fontWeight: FontWeight.bold),
                  ),
                  StarRating(rating: appointmentFeedback.artistWorkRate ?? 0)
                ],
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            appointmentFeedback.writtenFeedback ?? "",
            style: kTextStyle,
          )
        ],
      ),
    );
  }
}
