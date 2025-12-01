import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurpleAccent,
          foregroundColor: Colors.white,
        ),
        sliderTheme: const SliderThemeData(
          showValueIndicator: ShowValueIndicator.always,
          activeTrackColor: Colors.deepPurple,
          thumbColor: Colors.deepPurple,
        ),
      ),
      home: const ContainerConfiguratorPage(),
    );
  }
}

class ContainerConfiguratorPage extends StatefulWidget {
  const ContainerConfiguratorPage({super.key});

  @override
  State<ContainerConfiguratorPage> createState() =>
      _ContainerConfiguratorPageState();
}

class _ContainerConfiguratorPageState extends State<ContainerConfiguratorPage> {
  double _width = 76.09;
  double _height = 83.80;
  double _topRightRadius = 66.95;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildSliderRow(
              label: "Width",
              value: _width,
              min: 20.0,
              max: 200.0,
              onChanged: (val) => setState(() => _width = val),
            ),
            _buildSliderRow(
              label: "Height",
              value: _height,
              min: 20.0,
              max: 200.0,
              onChanged: (val) => setState(() => _height = val),
            ),
            _buildSliderRow(
              label: "Radius",
              value: _topRightRadius,
              min: 0.0,
              max: 100.0,
              onChanged: (val) => setState(() => _topRightRadius = val),
            ),
            const SizedBox(height: 40),
            Container(
              width: _width,
              height: _height,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(_topRightRadius),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderRow({
    required String label,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 120,
          child: Text(
            "$label: ${value.toStringAsFixed(2)}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        Expanded(
          child: Slider(
            value: value,
            min: min,
            max: max,
            label: value.toStringAsFixed(2),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}