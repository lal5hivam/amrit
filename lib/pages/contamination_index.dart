import 'package:flutter/material.dart';

class ContaminationIndex extends StatefulWidget {
  const ContaminationIndex({super.key});

  @override
  State<ContaminationIndex> createState() => _ContaminationIndexState();
}

class _ContaminationIndexState extends State<ContaminationIndex> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contamination Index'),
        backgroundColor: Colors.blue,
      ),
      body: const Center(
        child: Text('Contamination Index Page'),
      ),
    );
  }
}
