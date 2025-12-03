import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo Home Page',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const MethodChannel _platform = MethodChannel('lab14/native');
  final ImagePicker _picker = ImagePicker();

  String _nativeValue = '';
  File? _imageFile;

  Future<void> _getNativeDate() async {
    try {
      final result = await _platform.invokeMethod<String>('getCurrentDate');
      setState(() {
        _nativeValue = result ?? '';
      });
    } on PlatformException catch (e) {
      setState(() {
        _nativeValue = 'Error: ${e.message}';
      });
    }
  }

  Future<void> _takePhoto() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.camera);
    if (picked == null) return;
    setState(() {
      _imageFile = File(picked.path);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FilledButton(
              onPressed: _getNativeDate,
              child: const Text('Get native date'),
            ),
            const SizedBox(height: 8),
            Text(
              _nativeValue.isEmpty
                  ? 'Натисни кнопку щоб отримати дату'
                  : _nativeValue,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _takePhoto,
              child: const Text('Take photo'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: _imageFile == null
                    ? const Text('Фото ще не зроблено')
                    : Image.file(_imageFile!),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
