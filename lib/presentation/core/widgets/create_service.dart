import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/presentation/core/helpers/utils.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/add_service.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';

import '../../../domain/feature/service/entities/service.dart';

class CreateService extends StatefulWidget {
  final Function(List<Service>) onSubmit;
  final ServiceController serviceController;
  CreateService({
    super.key,
    required this.onSubmit,
    required this.serviceController,
  });

  @override
  State<CreateService> createState() => _CreateServiceState();
}

class _CreateServiceState extends State<CreateService> {
  List<ServiceTextEditingController> serviceTextEditingController = [
    ServiceTextEditingController(
        name: TextEditingController(), price: TextEditingController())
  ];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        constraints: BoxConstraints(minHeight: Get.height),
        color: kBackgroundColor,
        padding: EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Ajouter vos services",
              style: kTitleStyle,
            ),
            SizedBox(height: 15),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: serviceTextEditingController.length,
              itemBuilder: (ctx, i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      // Expanded pour le formulaire
                      Expanded(
                        child: AddService(
                          name: serviceTextEditingController[i].name,
                          price: serviceTextEditingController[i].price,
                          serviceController: widget.serviceController,
                        ),
                      ),
                      SizedBox(width: 8),
                      // Bouton supprimer sauf pour le premier élément
                      if (i != 0)
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              serviceTextEditingController.removeAt(i);
                            });
                          },
                        ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 10),
            Center(
              child: NButton(
                backgroundColor: kPrimary,
                textStyle: kTitleStyle.copyWith(color: Colors.white),
                onPressed: () {
                  setState(() {
                    serviceTextEditingController.add(
                        ServiceTextEditingController(
                            name: TextEditingController(),
                            price: TextEditingController()));
                  });
                },
                titleText: "+",
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: NButton(
                backgroundColor: kPrimary,
                onPressed: () {
                  List<Service> services = [];

                  for (ServiceTextEditingController element
                      in serviceTextEditingController) {
                    services.add(Service(
                        serviceName: element.name.text,
                        price: double.tryParse(
                            element.price.text.replaceAll(",", "."))));
                  }
                  // Vérification : aucun champ ne doit être null ou vide
                  bool hasError = false;

                  for (var s in services) {
                    if (s.serviceName == null ||
                        s.serviceName!.trim().isEmpty) {
                      hasError = true;
                      break;
                    }
                    if (s.price == null) {
                      hasError = true;
                      break;
                    }
                  }

                  if (hasError) {
                    snackBarError(
                        "Veuillez remplir tous les champs avant de continuer.");
                    return;
                  }

                  // Si tout est bon → envoi
                  widget.onSubmit(services);
                },
                titleText: "Enregistrer",
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceTextEditingController {
  final TextEditingController name;
  final TextEditingController price;

  ServiceTextEditingController({required this.name, required this.price});
}
