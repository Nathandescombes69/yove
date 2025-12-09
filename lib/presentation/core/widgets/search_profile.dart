import 'package:flutter/material.dart';
import 'package:yove/domain/feature/check_availability/entities/check_availability.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/date_picker_field.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';
import 'package:yove/presentation/core/widgets/service_search_field.dart';

class SearchProfile extends StatefulWidget {
  final Function(CheckAvailability) onSubmit;
  final ServiceController serviceController;
  const SearchProfile({
    super.key,
    required this.onSubmit,
    required this.serviceController,
  });

  @override
  State<SearchProfile> createState() => _SearchProfileState();
}

class _SearchProfileState extends State<SearchProfile> {
  TextEditingController cityController = TextEditingController();
  TextEditingController serviceTextController = TextEditingController();

  DateTime? dateTime;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.fromLTRB(32, 64, 32, 32),
        color: kBackgroundColor,
        child: Column(
          children: [
            DateTimePickerField(
              label: "Choisir une date",
              onDateTimeSelected: (date) {
                dateTime = date;
                print("Date sélectionnée : $date");
              },
            ),
            SizedBox(
              height: 15,
            ),
            NTextFormField(
              textEditingController: cityController,
              placeholder: "Choisir une ville",
            ),
            SizedBox(
              height: 15,
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1), // Couleur de l’ombre
                    blurRadius: 8, // Adoucit l’ombre
                    offset: Offset(0, 4), // Décalage vertical
                  ),
                ],
              ),
              child: ServiceSearchField(
                controller: serviceTextController,
                getServicesNames: (text) async {
                  return await widget.serviceController.getServicesNames(text);
                },
              ),
            ),
            SizedBox(
              height: 15,
            ),
            NButton(
                backgroundColor: kPrimary,
                titleText: "Rechercher",
                onPressed: () {
                  CheckAvailability checkAvailability = CheckAvailability(
                      datetime: dateTime,
                      dayOfWeek: dateTime?.weekday,
                      startTime: TimeOfDay.fromDateTime(dateTime!),
                      endTime: TimeOfDay(
                          hour: dateTime!.hour + 1, minute: dateTime!.minute),
                      city: cityController.text,
                      service: serviceTextController.text);
                  widget.onSubmit(checkAvailability);
                })
          ],
        ),
      ),
    );
  }
}
