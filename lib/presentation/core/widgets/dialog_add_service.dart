import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/add_service.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';

class DialogAddService extends StatelessWidget {
  final Function(Service service) onSubmit;
  final ServiceController serviceController;
  const DialogAddService({
    super.key,
    required this.onSubmit,
    required this.serviceController,
  });

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController priceController = TextEditingController();

    return Dialog(
      backgroundColor: kBackgroundColor,
      child: IntrinsicHeight(
        child: Container(
          padding: EdgeInsets.all(32),
          child: Column(
            children: [
              Text(
                "Ajouter un service",
                style: kTitleStyle,
              ),
              SizedBox(
                height: 15,
              ),
              AddService(
                name: nameController,
                price: priceController,
                serviceController: serviceController,
              ),
              SizedBox(
                height: 15,
              ),
              NButton(
                  backgroundColor: kPrimary,
                  titleText: "Ajouter",
                  onPressed: () {
                    Get.back();
                    onSubmit(Service(
                        serviceName: nameController.text,
                        price: double.tryParse(
                            priceController.text.replaceAll(",", "."))));
                  })
            ],
          ),
        ),
      ),
    );
  }
}
