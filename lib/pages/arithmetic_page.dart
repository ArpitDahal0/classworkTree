import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _firstNumberController = TextEditingController();
  final _secondNumberController = TextEditingController();
  String _operation = '+';
  String? _result;
  String? _errorMessage;

  @override
  void dispose() {
    _firstNumberController.dispose();
    _secondNumberController.dispose();
    super.dispose();
  }

  void _calculate() {
    final firstNumber = double.tryParse(_firstNumberController.text.trim());
    final secondNumber = double.tryParse(_secondNumberController.text.trim());

    setState(() {
      _result = null;
      if (firstNumber == null ||
          secondNumber == null ||
          !firstNumber.isFinite ||
          !secondNumber.isFinite) {
        _errorMessage = 'Enter a valid number in both fields.';
        return;
      }
      if (_operation == '/' && secondNumber == 0) {
        _errorMessage = 'Cannot divide by zero.';
        return;
      }

      final result = switch (_operation) {
        '+' => firstNumber + secondNumber,
        '-' => firstNumber - secondNumber,
        '*' => firstNumber * secondNumber,
        '/' => firstNumber / secondNumber,
        _ => throw StateError('Unknown arithmetic operation: $_operation'),
      };
      _errorMessage = null;
      _result = result.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _firstNumberController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'First number'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _secondNumberController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Second number'),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _operation,
            decoration: const InputDecoration(labelText: 'Operation'),
            items: const [
              DropdownMenuItem(value: '+', child: Text('Addition (+)')),
              DropdownMenuItem(value: '-', child: Text('Subtraction (-)')),
              DropdownMenuItem(value: '*', child: Text('Multiplication (*)')),
              DropdownMenuItem(value: '/', child: Text('Division (/)')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _operation = value;
                  _result = null;
                  _errorMessage = null;
                });
              }
            },
          ),
          const SizedBox(height: 20),
          FilledButton(onPressed: _calculate, child: const Text('Calculate')),
          if (_errorMessage != null) ...[
            const SizedBox(height: 16),
            Text(
              _errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          if (_result != null) ...[
            const SizedBox(height: 24),
            Text(
              'Result: $_result',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ],
      ),
    );
  }
}
