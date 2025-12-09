import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/presentation/core/helpers/date_operation.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';

class RecapOffer extends StatefulWidget {
  final Service service;
  final DateTime datetime;
  final Function(bool) onSubmit;

  const RecapOffer({
    super.key,
    required this.service,
    required this.datetime,
    required this.onSubmit,
  });

  @override
  State<RecapOffer> createState() => _RecapOfferState();
}

class _RecapOfferState extends State<RecapOffer> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        constraints: BoxConstraints(maxHeight: 400),
        color: kBackgroundColor,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(Icons.close)),
            ),
            Text("Récapitulatif",
                style: kTitleTwoStyle.copyWith(
                    fontSize: 23, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text(
              "Service :",
              style: kTitleTwoStyle.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              "${widget.service.serviceName}",
              style: kTextStyle.copyWith(fontWeight: FontWeight.w300),
            ),
            SizedBox(height: 16),
            Text(
              "Date :",
              style: kTitleTwoStyle.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              "${formatDateTime(widget.datetime)}",
              style: kTextStyle.copyWith(fontWeight: FontWeight.w300),
            ),
            SizedBox(height: 16),
            Container(
              height: 40,
              margin: EdgeInsets.only(bottom: 16, top: 16),
              child: NButton(
                  backgroundColor: kPrimary,
                  titleText: "Valider",
                  onPressed: () {
                    widget.onSubmit(true);
                  }),
            )
          ],
        ),
      ),
    );
  }
}
