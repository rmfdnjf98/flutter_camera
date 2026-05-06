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
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _takePhoto() async {
    try {
      final value = await ImagePicker().pickImage(source: ImageSource.camera);
      debugPrint("카메라 반환값: $value");
      if (value != null) {
        debugPrint("저장경로: ${value.path}");
        await Gal.putImage(value.path);
        debugPrint("사진이 저장되었습니다");
      }
    } catch (e) {
      debugPrint("에러 발생: $e");
    }
  }
}
