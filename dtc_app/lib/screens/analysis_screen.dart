import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/results_provider.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  File? _image;
  bool loading = false;
  String? message;

  Future pickImage(ImageSource src) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: src, maxWidth: 1200);
    if (picked != null) setState(() => _image = File(picked.path));
  }

  @override
  Widget build(BuildContext context) {
    final resultsProv = Provider.of<ResultsProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Analizar imagen')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            _image == null
                ? Container(
                    height: 250,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Color(0xFFEDE2FF),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.image,
                        size: 80,
                        color: Color(0xFF7B4BFF),
                      ),
                    ),
                  )
                : Image.file(_image!, height: 250),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => pickImage(ImageSource.camera),
                  icon: Icon(Icons.camera),
                  label: Text('Cámara'),
                ),
                SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () => pickImage(ImageSource.gallery),
                  icon: Icon(Icons.photo_library),
                  label: Text('Galería'),
                ),
              ],
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: _image == null || loading
                  ? null
                  : () async {
                      setState(() {
                        loading = true;
                        message = null;
                      });
                      final res = await resultsProv.analyzeImage(_image!);
                      setState(() {
                        loading = false;
                      });
                      if (res == null) {
                        setState(() => message = 'Error al analizar');
                      } else {
                        Navigator.pushNamed(
                          // ignore: use_build_context_synchronously
                          context,
                          '/result',
                          arguments: res.id,
                        );
                      }
                    },
              child: loading ? CircularProgressIndicator() : Text('Analizar'),
            ),
            if (message != null)
              Text(message!, style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
