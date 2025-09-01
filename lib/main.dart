import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(DiceRollerApp());
}

class DiceRollerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DiceRollerScreen(),
    );
  }
}

class DiceRollerScreen extends StatefulWidget {
  @override
  _DiceRollerScreenState createState() => _DiceRollerScreenState();
}

class _DiceRollerScreenState extends State<DiceRollerScreen>
    with SingleTickerProviderStateMixin {
  int _numberOfDice = 1;
  List<int> _diceNumbers = [1];
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = Tween(begin: 0.0, end: 2 * pi).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _rollDice() async {
    await _controller.forward(); // Start the rotation animation
    _controller.reset();
    setState(() {
      _diceNumbers = List.generate(_numberOfDice, (index) => Random().nextInt(6) + 1);
    });
  }

  int _calculateTotalSum() {
    return _diceNumbers.reduce((a, b) => a + b);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dice Roller'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          DropdownButton<int>(
            value: _numberOfDice,
            items: [1, 2, 3, 4, 5, 6].map((int value) {
              return DropdownMenuItem<int>(
                value: value,
                child: Text('$value Dice'),
              );
            }).toList(),
            onChanged: (int? newValue) {
              setState(() {
                _numberOfDice = newValue ?? 1;
                _diceNumbers = List.generate(_numberOfDice, (index) => 1);
              });
            },
          ),
          SizedBox(height: 20),
          Expanded(
            child: Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10.0,
                runSpacing: 10.0,
                children: _diceNumbers.map((diceNumber) {
                  return AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _animation.value,
                        child: Image.asset(
                          'assets/dice$diceNumber.png',
                          width: 100,
                          height: 100,
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Total Sum: ${_calculateTotalSum()}',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: _rollDice,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            child: Text(
              'Roll Dice',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
