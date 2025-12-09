import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';

class DialogChoseService extends StatefulWidget {
  final List<Service> services;
  final Function(Service?) onSubmit;

  const DialogChoseService(
      {super.key, required this.services, required this.onSubmit});

  @override
  State<DialogChoseService> createState() => _DialogChoseServiceState();
}

class _DialogChoseServiceState extends State<DialogChoseService> {
  Service? selectedService;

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
            Text("Sélectionnez un service", style: kTitleTwoStyle),
            SizedBox(height: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ListView.builder(
                  itemCount: widget.services.length,
                  itemBuilder: (context, index) {
                    final service = widget.services[index];
                    final isSelected = selectedService?.id == service.id;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedService = service;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 4),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected ? kPrimary.withOpacity(0.2) : null,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected ? kPrimary : Colors.grey.shade300,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              service.serviceName ?? "",
                              style: TextStyle(
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal),
                            ),
                            Text("${service.price?.toStringAsFixed(2) ?? 0}€"),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Container(
              height: 40,
              margin: EdgeInsets.only(bottom: 16, top: 16),
              child: NButton(
                  backgroundColor: kPrimary,
                  titleText: "Valider",
                  onPressed: () {
                    widget.onSubmit(selectedService);
                  }),
            )
          ],
        ),
      ),
    );
  }
}
