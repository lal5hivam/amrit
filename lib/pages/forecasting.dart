import 'package:flutter/material.dart';

class Forecasting extends StatefulWidget {
  const Forecasting({super.key});

  @override
  State<Forecasting> createState() => _ForecastingState();
}

class _ForecastingState extends State<Forecasting> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forecasting'),
        backgroundColor: Colors.blue,
      ),
      body: const Center(
        child: Text('Forecasting Page'),
      ),
    );
  }
}
