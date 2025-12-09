import 'package:flutter/material.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';
import 'package:yove/presentation/core/widgets/service_search_field.dart';

class AddService extends StatelessWidget {
  final TextEditingController name;
  final TextEditingController price;
  final ServiceController serviceController;

  const AddService({
    super.key,
    required this.name,
    required this.price,
    required this.serviceController,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: ServiceSearchField(
            controller: name,
            getServicesNames: (text) async {
              return await serviceController.getServicesNames(text);
            },
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: NTextFormField(
            placeholder: "Prix",
            textInputType: TextInputType.number,
            textEditingController: price,
          ),
        ),
      ],
    );
  }
}
