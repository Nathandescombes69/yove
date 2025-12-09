import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/availability/entities/availability.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';

class UpdateAvailabilities extends StatefulWidget {
  final Function(List<Availability>) onSubmit;
  final List<Availability> initialAvailabilities;

  UpdateAvailabilities({
    super.key,
    required this.onSubmit,
    required this.initialAvailabilities,
  });

  @override
  _UpdateAvailabilitiesState createState() => _UpdateAvailabilitiesState();
}

class _UpdateAvailabilitiesState extends State<UpdateAvailabilities> {
  final List<String> days = [
    "Lundi",
    "Mardi",
    "Mercredi",
    "Jeudi",
    "Vendredi",
    "Samedi",
    "Dimanche"
  ];

  final Map<int, String> reverseDayMap = {
    1: "Lundi",
    2: "Mardi",
    3: "Mercredi",
    4: "Jeudi",
    5: "Vendredi",
    6: "Samedi",
    7: "Dimanche",
  };

  Map<String, List<Availability>> availabilities = {};

  @override
  void initState() {
    super.initState();

    // Initialise les listes vides pour chaque jour
    for (var d in days) {
      availabilities[d] = [];
    }

    // Pré-remplissage des dispo existantes
    for (var a in widget.initialAvailabilities) {
      final dayName = reverseDayMap[a.dayOfWeek];
      if (dayName != null) {
        availabilities[dayName]!.add(a);
      }
    }
  }

  List<Availability> getAllAvailabilities() {
    final Map<String, int> dayMap = {
      "Lundi": 1,
      "Mardi": 2,
      "Mercredi": 3,
      "Jeudi": 4,
      "Vendredi": 5,
      "Samedi": 6,
      "Dimanche": 7,
    };

    List<Availability> allSlots = [];

    availabilities.forEach((day, slots) {
      for (var slot in slots) {
        allSlots.add(
          Availability(
            id: slot.id,
            dayOfWeek: dayMap[day],
            startTime: slot.startTime,
            endTime: slot.endTime,
          ),
        );
      }
    });

    return allSlots;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.fromLTRB(32, Get.mediaQuery.padding.top, 32, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.close)),
              ),
              Text("Mes disponibilités", style: kTitleStyle),
              Column(
                children: days.map((day) {
                  return Theme(
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      title: Text(day,
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      children: [
                        ...availabilities[day]!.map((slot) {
                          return ListTile(
                            title: Text(
                                "${slot.startTime?.format(context)} - ${slot.endTime?.format(context)}"),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  availabilities[day]!.remove(slot);
                                });
                              },
                            ),
                          );
                        }).toList(),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: SizedBox(
                            height: 40,
                            child: NButton(
                              backgroundColor: kPrimary,
                              titleText: "Ajouter une plage",
                              onPressed: () async {
                                final newSlot = await _pickTimeRange(context);
                                if (newSlot != null) {
                                  setState(() {
                                    availabilities[day]!.add(newSlot);
                                  });
                                }
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                }).toList(),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 16),
                child: NButton(
                  backgroundColor: kPrimary,
                  titleText: "Enregistrer",
                  onPressed: () {
                    widget.onSubmit(getAllAvailabilities());
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<Availability?> _pickTimeRange(BuildContext context) async {
    TimeOfDay? start = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: 9, minute: 0),
    );

    if (start == null) return null;

    TimeOfDay? end = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: start.hour + 1, minute: start.minute),
    );

    if (end == null) return null;

    return Availability(startTime: start, endTime: end);
  }
}
