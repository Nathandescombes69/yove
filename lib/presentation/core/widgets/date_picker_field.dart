import 'package:flutter/material.dart';
import 'package:yove/presentation/core/styles/styles.dart';

class DateTimePickerField extends StatefulWidget {
  final String label;
  final ValueChanged<DateTime> onDateTimeSelected;
  final DateTime? initialDateTime;

  const DateTimePickerField({
    super.key,
    required this.label,
    required this.onDateTimeSelected,
    this.initialDateTime,
  });

  @override
  State<DateTimePickerField> createState() => _DateTimePickerFieldState();
}

class _DateTimePickerFieldState extends State<DateTimePickerField> {
  DateTime? selectedDateTime;

  @override
  void initState() {
    super.initState();
    selectedDateTime = widget.initialDateTime;
  }

  Future<void> _pickDateTime() async {
    DateTime now = DateTime.now();

    // Étape 1 → Picker de date
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDateTime ?? now,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: kPrimary,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate == null) return;

    // Étape 2 → Picker d’heure
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedDateTime != null
          ? TimeOfDay(
              hour: selectedDateTime!.hour,
              minute: selectedDateTime!.minute,
            )
          : TimeOfDay(hour: 12, minute: 0),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: kPrimary,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime == null) return;

    // Combine date + time
    final result = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    setState(() => selectedDateTime = result);
    widget.onDateTimeSelected(result);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _pickDateTime,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedDateTime != null
                  ? "${selectedDateTime!.day}/${selectedDateTime!.month}/${selectedDateTime!.year} "
                      "à ${selectedDateTime!.hour.toString().padLeft(2, '0')}:"
                      "${selectedDateTime!.minute.toString().padLeft(2, '0')}"
                  : widget.label,
              style: TextStyle(
                fontSize: 16,
                color: selectedDateTime != null
                    ? Colors.black
                    : Colors.grey.shade600,
              ),
            ),
            Icon(Icons.access_time, size: 22, color: Colors.grey.shade700),
          ],
        ),
      ),
    );
  }
}
