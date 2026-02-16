import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Enhanced Counter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  final int _maxLimit = 100;
  final TextEditingController _incrementController = TextEditingController(text: '1');
  List<int> _history = [0];
  String _message = '';

  int get _incrementValue {
    final parsed = int.tryParse(_incrementController.text);
    return (parsed != null && parsed > 0) ? parsed : 1;
  }

  Color get _counterColor {
    if (_counter == 0) return Colors.red;
    if (_counter >= 50) return Colors.green;
    return Colors.blue;
  }

  void _increment() {
    setState(() {
      int newValue = _counter + _incrementValue;
      if (newValue >= _maxLimit) {
        _counter = _maxLimit;
        _message = 'Maximum limit reached!';
      } else {
        _counter = newValue;
        _message = '';
      }
      _history.add(_counter);
      _checkTarget();
    });
  }

  void _decrement() {
    setState(() {
      int newValue = _counter - _incrementValue;
      _counter = newValue < 0 ? 0 : newValue;
      _message = '';
      _history.add(_counter);
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
      _message = '';
      _history.add(_counter);
    });
  }

  void _undo() {
    setState(() {
      if (_history.length > 1) {
        _history.removeLast();
        _counter = _history.last;
        _message = '';
      }
    });
  }

  void _checkTarget() {
    if (_counter == 50 || _counter == 100) {
      _message = '🎉 Congratulations! You reached $_counter!';
    }
  }

  @override
  void dispose() {
    _incrementController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enhanced Counter App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Counter display
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                decoration: BoxDecoration(
                  color: _counterColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _counterColor, width: 2),
                ),
                child: Text(
                  '$_counter',
                  style: TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    color: _counterColor,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Message display
            if (_message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  _message,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _counter == _maxLimit ? Colors.red : Colors.green,
                  ),
                ),
              ),

            // Slider
            Slider(
              min: 0,
              max: _maxLimit.toDouble(),
              value: _counter.toDouble(),
              onChanged: (double value) {
                setState(() {
                  _counter = value.toInt();
                  _history.add(_counter);
                  _message = '';
                  if (_counter == _maxLimit) {
                    _message = 'Maximum limit reached!';
                  }
                  _checkTarget();
                });
              },
              activeColor: _counterColor,
              inactiveColor: Colors.grey.shade300,
            ),

            const SizedBox(height: 10),

            // Custom increment input
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Step value: ', style: TextStyle(fontSize: 16)),
                SizedBox(
                  width: 60,
                  child: TextField(
                    controller: _incrementController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Increment / Decrement / Reset buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _decrement,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  child: const Text('− Decrement'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _increment,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text('+ Increment'),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _reset,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Reset'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _history.length > 1 ? _undo : null,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                  child: const Text('Undo'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Counter history
            const Text(
              'Counter History:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: _history.length,
                itemBuilder: (context, index) {
                  final reversedIndex = _history.length - 1 - index;
                  return ListTile(
                    dense: true,
                    leading: CircleAvatar(
                      radius: 14,
                      child: Text('${reversedIndex + 1}', style: const TextStyle(fontSize: 12)),
                    ),
                    title: Text('Value: ${_history[reversedIndex]}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}