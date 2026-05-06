import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:gal/gal.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  File? _selectedImage;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            const Expanded(
              child: Center(
                child: Text(
                  "사진 저장하기",
                  style: TextStyle(fontSize: 50.0),
                ),
              ),
            ),
            Container(
              child: _selectedImage != null
                  ? Image.file(_selectedImage!)
                  : Text("사진 없음"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    _takePhoto();
                  },
                  icon: const Icon(Icons.camera_alt_outlined),
                  iconSize: 50.0,
                ),
                IconButton(
                  onPressed: _pickImageFromGallery,
                  icon: const Icon(Icons.image_outlined),
                  iconSize: 50.0,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _pickImageFromGallery() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
      });
    }
  }

  void _takePhoto() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.camera,
    );
    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
      });
      try {
        await Gal.putImage(pickedImage.path);
        print("사진이 저장되었습니다");
      } catch (e) {
        print("사진 저장 오류: $e");
      }
    }
  }
}
