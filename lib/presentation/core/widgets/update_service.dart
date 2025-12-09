import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';
import 'package:yove/presentation/core/helpers/utils.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/dialog_add_service.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';

class UpdateService extends StatefulWidget {
  final List<Service> services;
  final ServiceController serviceController;

  const UpdateService({
    super.key,
    required this.services,
    required this.serviceController,
  });

  @override
  State<UpdateService> createState() => _UpdateServiceState();
}

class _UpdateServiceState extends State<UpdateService> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        constraints: BoxConstraints(minHeight: Get.height),
        color: kBackgroundColor,
        padding: EdgeInsets.fromLTRB(32, Get.mediaQuery.padding.top, 16, 32),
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
            Text(
              "Mes services",
              style: kTitleStyle,
            ),
            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              itemCount: widget.services.length,
              shrinkWrap: true,
              itemBuilder: (context, index) => Row(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.symmetric(vertical: 5),
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(8)),
                    child: Container(
                      height: 50,
                      width: Get.width - 48,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              widget.services[index].serviceName!,
                              style: kTitleTwoStyle,
                            ),
                          ),
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "${widget.services[index].price.toString()}€",
                                style: kTitleTwoStyle,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () async {
                                  try {
                                    await Get.find<ServiceController>()
                                        .deleteService(
                                            widget.services[index].id!);
                                  } catch (e) {
                                    debugPrint(e.toString());
                                  }

                                  setState(() {
                                    widget.services.removeAt(index);

                                    Get.replace(Get.find<User>()
                                        .copyWith(services: widget.services));
                                  });
                                },
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Center(
                child: NButton(
                    backgroundColor: kPrimary,
                    titleText: "Ajouter un service",
                    onPressed: () {
                      Get.dialog(DialogAddService(
                          serviceController: widget.serviceController,
                          onSubmit: (service) async {
                            try {
                              String msg = await Get.find<ServiceController>()
                                  .createMassService([service]);
                              snackBarSuccess(msg);
                              setState(() {
                                widget.services.add(service);
                              });

                              Get.replace(Get.find<User>()
                                  .copyWith(services: widget.services));
                            } catch (e) {
                              if (e is ApiException) {
                                snackBarError(e.message);
                              } else {
                                snackBarError(
                                    "Erreur lors de l'ajout du service. Réessayez plus tard.");
                              }
                            }
                          }));
                    })),
            SizedBox(
              height: 15,
            ),
          ],
        ),
      ),
    );
  }
}
