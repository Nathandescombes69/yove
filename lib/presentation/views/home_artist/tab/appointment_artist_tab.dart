import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/import_profile_picture.dart';
import 'package:yove/presentation/core/widgets/item_appointment.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/update_availabilities.dart';
import 'package:yove/presentation/core/widgets/update_service.dart';
import 'package:yove/presentation/views/home_artist/home_artist_view_controller.dart';

class AppointmentArtistTab extends GetView<HomeArtistViewController> {
  AppointmentArtistTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(16, 16, 16, 32),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              "Mes rendez-vous",
              style: kTitleStyle,
            ),
            SizedBox(
              height: 15,
            ),
            controller.appointment.isNotEmpty
                ? ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.appointment.length,
                    itemBuilder: (ctx, index) => ItemAppointment(
                        appointment: controller.appointment[index]),
                  )
                : Center(
                    child: Text(
                    "Vous n'avez aucun rendez-vous",
                    style: kTitleTwoStyle.copyWith(fontWeight: FontWeight.w300),
                  )),
          ]),
        ),
      ),
    );
  }
}
