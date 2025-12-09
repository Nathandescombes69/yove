import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/star_rating.dart';
import 'package:yove/presentation/navigation/routes.dart';

class ProfileItem extends StatefulWidget {
  final User user;

  ProfileItem({
    required this.user,
  }) : super();

  @override
  State<ProfileItem> createState() => _ProfileItemState();
}

class _ProfileItemState extends State<ProfileItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(widget.user.profilePicture ?? "")),
                  color: Colors.grey,
                  shape: BoxShape.circle,
                ),
                margin: EdgeInsets.only(bottom: 10, right: 10),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${widget.user.firstName} ${widget.user.lastName}",
                      style:
                          kTitleTwoStyle.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "${widget.user.phoneNumber}",
                      style:
                          kTitleTwoStyle.copyWith(fontWeight: FontWeight.w300),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (widget.user.notation != null)
            Row(
              children: [
                StarRating(rating: widget.user.notation!),
                SizedBox(
                  width: 10,
                ),
                Text(
                  widget.user.notation!.toString(),
                  style: kTextStyle.copyWith(fontSize: 20),
                )
              ],
            )
          else
            Text(
              "Aucune note",
              style: kTitleTwoStyle.copyWith(fontWeight: FontWeight.w600),
            ),
        ],
      ),
    );
  }
}
