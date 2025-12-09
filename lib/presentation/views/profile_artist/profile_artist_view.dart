import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:yove/domain/feature/check_availability/entities/check_availability.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/star_rating.dart';
import 'package:yove/presentation/views/profile_artist/profile_artist_view_controller.dart';
import 'package:yove/presentation/views/profile_artist/widget/feedback_widget.dart';

class ProfileArtistView extends GetView<ProfileArtistViewController> {
  ProfileArtistView() : super();

  @override
  Widget build(BuildContext context) {
    return controller.obx((state) => _buildContent(context));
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
                          image: NetworkImage(
                              controller.userProfile.profilePicture ?? ""))),
                  margin: EdgeInsets.only(bottom: 10, right: 10),
                ),
                Text(
                  "${controller.userProfile.firstName} ${controller.userProfile.lastName}",
                  style: kTitleStyle.copyWith(fontWeight: FontWeight.w600),
                ),
                if (controller.userProfile.notation != null)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      StarRating(rating: controller.userProfile.notation!),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        controller.userProfile.notation!.toString(),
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
                  height: 15,
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: NButton(
                          backgroundColor: kPrimary,
                          titleText: "Réserver",
                          onPressed: () async {
                            await controller.reserve();
                            print(Get.find<CheckAvailability>());
                          }),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                        child: Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                                border: BoxBorder.all(color: kPrimary),
                                borderRadius: BorderRadius.circular(20)),
                            child: Icon(
                              FontAwesome.message,
                              color: kPrimary,
                            )))
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                if (controller.userProfile.services != null) ...[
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
                      itemCount: controller.userProfile.services?.length,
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
                                    controller
                                        .userProfile.services![i].serviceName!,
                                    style: kTitleTwoStyle,
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      "${controller.userProfile.services![i].price.toString()}€",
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
                    "Avis (${controller.appointmentFeedback.length})",
                    style: kTitleStyle.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.appointmentFeedback.length,
                    itemBuilder: (ctx, i) => FeedbackWidget(
                          appointmentFeedback:
                              controller.appointmentFeedback[i],
                        )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
