import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class LocalImageUploadPage extends StatefulWidget {
  const LocalImageUploadPage({super.key});

  @override
  State<LocalImageUploadPage> createState() => _LocalImageUploadPageState();
}

class _LocalImageUploadPageState extends State<LocalImageUploadPage> {
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> pickAndSaveImage() async {
    final XFile? pickedImage =
        await _picker.pickImage(source: ImageSource.gallery);

    if (pickedImage == null) return;

    final directory = await getApplicationDocumentsDirectory();

    final String filePath =
        '${directory.path}/profile_${DateTime.now().millisecondsSinceEpoch}.jpg';

    final File savedImage =
        await File(pickedImage.path).copy(filePath);

    setState(() {
      _imageFile = savedImage;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Local Image Upload"),
        backgroundColor: cs.primary,
        foregroundColor: cs.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // img
            CircleAvatar(
              radius: 60,
              backgroundColor: cs.surfaceContainerHighest,
              backgroundImage:
                  _imageFile != null ? FileImage(_imageFile!) : null,
              child: _imageFile == null
                  ? Icon(Icons.person, size: 60, color: cs.primary)
                  : null,
            ),

            const SizedBox(height: 24),

            // button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: pickAndSaveImage,
                icon: const Icon(Icons.upload),
                label: const Text("Pick Image from Gallery"),
              ),
            ),

            const SizedBox(height: 16),

            // info
            Text(
              _imageFile == null
                  ? "No image selected"
                  : "Image saved locally!",
              style: TextStyle(color: cs.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}
