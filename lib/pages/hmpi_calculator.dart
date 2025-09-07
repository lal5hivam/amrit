import 'package:flutter/material.dart';

class HMPICalculator extends StatefulWidget {
  const HMPICalculator({super.key});

  @override
  State<HMPICalculator> createState() => _HMPICalculatorState();
}

class _HMPICalculatorState extends State<HMPICalculator> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HMPI Calculator'),
        backgroundColor: Colors.blue,
      ),
      body: const Center(
        child: Text('HMPI Calculator Page'),
      ),
    );
  }
}
