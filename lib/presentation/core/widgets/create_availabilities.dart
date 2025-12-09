import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:yove/domain/feature/availability/entities/availability.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';

class CreateAvailabilities extends StatefulWidget {
  Function(List<Availability>) onSubmit;
  CreateAvailabilities({
    super.key,
    required this.onSubmit,
  });
  @override
  _CreateAvailabilitiesState createState() => _CreateAvailabilitiesState();
}

class _CreateAvailabilitiesState extends State<CreateAvailabilities> {
  // Liste des jours
  final List<String> days = [
    "Lundi",
    "Mardi",
    "Mercredi",
    "Jeudi",
    "Vendredi",
    "Samedi",
    "Dimanche"
  ];

  // Map pour stocker les availabilities par jour
  Map<String, List<Availability>> availabilities = {};

  List<Availability> getAllAvailabilities() {
    List<Availability> allSlots = [];

    // Mapping des jours avec leur dayOfWeek
    final Map<String, int> dayMap = {
      "Lundi": 1,
      "Mardi": 2,
      "Mercredi": 3,
      "Jeudi": 4,
      "Vendredi": 5,
      "Samedi": 6,
      "Dimanche": 7,
    };

    availabilities.forEach((day, slots) {
      final int? dayNumber = dayMap[day];
      if (dayNumber != null) {
        for (var slot in slots) {
          allSlots.add(
            Availability(
              dayOfWeek: dayNumber,
              startTime: slot.startTime,
              endTime: slot.endTime,
            ),
          );
        }
      }
    });

    return allSlots;
  }

  @override
  void initState() {
    super.initState();
    // Initialiser les listes vides
    for (var day in days) {
      availabilities[day] = [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Ajouter vos disponibilités",
                style: kTitleStyle,
              ),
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
                    }),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<Availability?> _pickTimeRange(BuildContext context) async {
    // Picker pour l'heure de début
    TimeOfDay? start = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: 9, minute: 0),
    );

    if (start == null) return null;

    // Picker pour l'heure de fin
    TimeOfDay? end = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: start.hour + 1, minute: start.minute),
    );

    if (end == null) return null;

    return Availability(startTime: start, endTime: end);
  }
}
