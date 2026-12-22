import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class AreaCirclePage extends StatefulWidget {
  const AreaCirclePage({super.key});

  @override
  State<AreaCirclePage> createState() => _AreaCirclePageState();
}

class _AreaCirclePageState extends State<AreaCirclePage> {
  final _radiusController = TextEditingController();
  String? _area;
  String? _errorMessage;

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  void _calculateArea() {
    final radius = double.tryParse(_radiusController.text.trim());

    setState(() {
      _area = null;
      if (radius == null || !radius.isFinite || radius < 0) {
        _errorMessage = 'Enter a valid radius (zero or greater).';
        return;
      }
      _area = (math.pi * radius * radius).toStringAsFixed(2);
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area of Circle')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _radiusController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Radius'),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _calculateArea,
            child: const Text('Calculate Area'),
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 16),
            Text(
              _errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          if (_area != null) ...[
            const SizedBox(height: 24),
            Text(
              'Area: $_area',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ],
      ),
    );
  }
}
