import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';

class ImportProfilePicture extends StatefulWidget {
  Function(Uint8List? fileByte, String? fileName) onSubmit;
  bool withClose;
  ImportProfilePicture({
    super.key,
    required this.onSubmit,
    this.withClose = false,
  });

  @override
  State<ImportProfilePicture> createState() => _ImportProfilePictureState();
}

class _ImportProfilePictureState extends State<ImportProfilePicture> {
  File? pickedFile;
  Uint8List? fileByte;
  String? fileName;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.all(32),
        color: Colors.white,
        width: Get.width,
        child: Column(
          children: [
            if (widget.withClose)
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.close)),
              ),
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: Colors.grey,
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: pickedFile != null
                      ? FileImage(pickedFile!) as ImageProvider
                      : NetworkImage(Get.find<User>().profilePicture ?? "")
                          as ImageProvider,
                  fit: BoxFit.cover,
                ),
              ),
              margin: EdgeInsets.only(bottom: 25),
            ),
            NButton(
              backgroundColor: kPrimary,
              titleText: "Choisir une photo",
              onPressed: () async {
                FilePickerResult? result = await FilePicker.platform.pickFiles(
                  type: FileType.custom,
                  allowedExtensions: ['jpg', 'jpeg', 'png'],
                );

                if (result != null) {
                  final path = result.files.single.path;

                  if (path != null) {
                    // Lire les bytes manuellement
                    Uint8List bytes = await File(path).readAsBytes();

                    setState(() {
                      fileByte = bytes; // <-- Votre Uint8List est ici
                      fileName = result.files.single.name;
                      pickedFile = File(path);
                    });
                  } else {
                    print(
                        "Erreur : bytes null → lecture via path obligatoire sur macOS");
                  }
                }
              },
            ),
            SizedBox(
              height: 10,
            ),
            NButton(
              backgroundColor: kPrimary,
              titleText: "Enregistrer",
              onPressed: () async {
                widget.onSubmit(fileByte, fileName);
              },
            ),
          ],
        ),
      ),
    );
  }
}
