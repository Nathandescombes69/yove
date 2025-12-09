import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/appointment/entities/appointment.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/core/helpers/date_operation.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/date_picker_field.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';

class ItemAppointment extends StatelessWidget {
  final Appointment appointment;

  ItemAppointment({
    super.key,
    required this.appointment,
  });

  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    return Container(
        width: Get.width,
        padding: EdgeInsets.all(10),
        margin: EdgeInsets.only(top: 5, bottom: 5),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(15)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              appointment.service?.serviceName ?? "",
              style: kTextStyle.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              Get.find<User>().isArtist ?? false
                  ? "Rendez-vous avec ${appointment.client?.firstName} ${appointment.client?.lastName}"
                  : "Rendez-vous avec ${appointment.artist?.firstName} ${appointment.artist?.lastName}",
              style: kTextSmallStyle.copyWith(fontSize: 10),
            ),
            SizedBox(
              height: 15,
            ),
            Text(formatDateTime(appointment.date ?? DateTime.now())),
          ],
        ));
  }
}
