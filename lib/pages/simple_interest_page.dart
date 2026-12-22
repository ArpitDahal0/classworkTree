import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();
  String? _interest;
  String? _totalAmount;
  String? _errorMessage;

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _calculateInterest() {
    final principal = double.tryParse(_principalController.text.trim());
    final rate = double.tryParse(_rateController.text.trim());
    final time = double.tryParse(_timeController.text.trim());
    final values = [principal, rate, time];

    setState(() {
      _interest = null;
      _totalAmount = null;
      if (values.any((value) => value == null || !value.isFinite)) {
        _errorMessage = 'Enter valid numbers in all fields.';
        return;
      }
      if (principal! < 0 || rate! < 0 || time! < 0) {
        _errorMessage = 'Values cannot be negative.';
        return;
      }

      final interest = (principal * rate * time) / 100;
      _interest = interest.toStringAsFixed(2);
      _totalAmount = (principal + interest).toStringAsFixed(2);
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _principalController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Principal Amount'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _rateController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Rate of Interest (%)',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _timeController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Time in Years'),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _calculateInterest,
            child: const Text('Calculate'),
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 16),
            Text(
              _errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          if (_interest != null && _totalAmount != null) ...[
            const SizedBox(height: 24),
            Text(
              'Simple Interest: $_interest',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Total Amount: $_totalAmount',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ],
      ),
    );
  }
}
