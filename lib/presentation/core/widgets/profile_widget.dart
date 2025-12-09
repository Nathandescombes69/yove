import 'package:flutter/material.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';
import 'package:yove/presentation/core/widgets/service_search_field.dart';
import 'package:yove/presentation/core/widgets/star_rating.dart';
import 'package:yove/presentation/views/profile_artist/widget/feedback_widget.dart';

class ProfileWidget extends StatefulWidget {
  final User user;

  const ProfileWidget({
    super.key,
    required this.user,
  });

  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildContent(context);
  }

  Widget _buildContent(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          shadowColor: Colors.white,
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.only(left: 32, right: 32, bottom: 32),
            child: Column(
              children: [
                Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image:
                              NetworkImage(widget.user.profilePicture ?? ""))),
                  margin: EdgeInsets.only(bottom: 10, right: 10),
                ),
                Text(
                  "${widget.user.firstName} ${widget.user.lastName}",
                  style: kTitleStyle.copyWith(fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  height: 20,
                ),
                if (widget.user.notation != null)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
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
                    "Pas encore de note",
                    style: kTextStyle,
                  ),
                SizedBox(
                  height: 30,
                ),
                if (widget.user.services != null &&
                    (widget.user.services?.isNotEmpty ?? false)) ...[
                  Divider(
                    thickness: 1,
                    indent: 40,
                    endIndent: 40,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Services proposés",
                      style: kTitleStyle.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: widget.user.services?.length,
                      itemBuilder: (ctx, i) => Container(
                            margin: EdgeInsets.only(top: 10),
                            padding: EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8)),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    widget.user.services![i].serviceName!,
                                    style: kTitleTwoStyle,
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      "${widget.user.services![i].price.toString()}€",
                                      style: kTitleTwoStyle,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          )),
                  SizedBox(
                    height: 20,
                  ),
                ],
                Divider(
                  thickness: 1,
                  indent: 40,
                  endIndent: 40,
                ),
                SizedBox(
                  height: 20,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Avis (${widget.user.feedback?.length ?? "0"})",
                    style: kTitleStyle.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                if (widget.user.feedback != null &&
                    (widget.user.feedback?.isNotEmpty ?? false))
                  ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: widget.user.feedback?.length,
                      itemBuilder: (ctx, i) => FeedbackWidget(
                            appointmentFeedback: widget.user.feedback![i],
                          ))
                else
                  Text("Aucun avis"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
