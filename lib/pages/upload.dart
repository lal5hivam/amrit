import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../services/preprocessing.dart';
import 'uploaded.dart';

class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  String? _fileName;
  String? _filePath;

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv', 'xlsx', 'xls'],
    );

    if (result != null && mounted) {
      setState(() {
        _fileName = result.files.single.name;
        _filePath = result.files.single.path;
      });

      // Start preprocessing immediately
      if (_filePath != null && mounted) {
        await _startPreprocessing();
      }
    }
  }

  Future<void> _startPreprocessing() async {
    if (!mounted) return;

    // Navigate to processing animation
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProcessingAnimation(),
      ),
    );

    try {
      // Perform preprocessing
      await PreprocessingService.preprocessFile(_filePath!);

      // If preprocessing successful, navigate to uploaded page
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => UploadedPage(
              fileName: _fileName!,
              filePath: _filePath!,
            ),
          ),
        );
      }
    } catch (e) {
      // If preprocessing fails, go back to upload page and show error
      if (mounted) {
        Navigator.pop(context); // Remove processing animation
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Preprocessing failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Data'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.cloud_upload,
                size: 100,
                color: Colors.blue,
              ),
              const SizedBox(height: 20),
              const Text(
                'Upload CSV or Excel File',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Select a CSV or Excel file to upload and analyze',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.file_upload),
                label: const Text('Choose File'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 20),
              if (_fileName != null)
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.blue),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.file_present, color: Colors.blue),
                      const SizedBox(width: 10),
                      Text(
                        'Selected: $_fileName',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 20),
              if (_filePath != null)
                ElevatedButton(
                  onPressed: _startPreprocessing,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  child: const Text('Process File'),
                ),
              const SizedBox(height: 10),
              if (_filePath != null)
                const Text(
                  'Note: File processing starts automatically when selected',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
