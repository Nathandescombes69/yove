import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/presentation/core/helpers/date_operation.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/date_picker_field.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';

class AskDate extends StatefulWidget {
  final Function(DateTime?) onSubmit;

  const AskDate({
    super.key,
    required this.onSubmit,
  });

  @override
  State<AskDate> createState() => _AskDateState();
}

class _AskDateState extends State<AskDate> {
  DateTime? selectedDate;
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text("Date du rendez-vous",
                  textAlign: TextAlign.center,
                  style: kTitleTwoStyle.copyWith(fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: DateTimePickerField(
                label: "Choisir une date",
                onDateTimeSelected: (date) {
                  selectedDate = date;
                  print("Date sélectionnée : $date");
                },
              ),
            ),
            SizedBox(height: 16),
            Container(
              height: 40,
              margin: EdgeInsets.only(bottom: 16, top: 16),
              child: NButton(
                  backgroundColor: kPrimary,
                  titleText: "Valider",
                  onPressed: () {
                    widget.onSubmit(selectedDate);
                  }),
            )
          ],
        ),
      ),
    );
  }
}
