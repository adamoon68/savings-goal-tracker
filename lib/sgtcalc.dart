import 'package:flutter/material.dart';

class SavingsGoalTracker extends StatefulWidget {
  const SavingsGoalTracker({super.key});

  @override
  State<SavingsGoalTracker> createState() => _SavingsGoalTrackerState();
}
// savings goal tracker state
class _SavingsGoalTrackerState extends State<SavingsGoalTracker> {
  final TextEditingController targetController = TextEditingController();
  final TextEditingController periodController = TextEditingController();
  final TextEditingController startController = TextEditingController();

  String frequency = 'Weekly';
  final List<String> freqOptions = ['Daily', 'Weekly', 'Monthly'];

  double? result;
  String? warning;
  
  void calculateWeeks() {
    double target = double.tryParse(targetController.text) ?? 0;
    double period = double.tryParse(periodController.text) ?? 0;
    double start = double.tryParse(startController.text) ?? 0;

    // exception handling for invalid inputs
    if (target <= 0 || period <= 0) {
      setState(() {
        warning = "Please enter valid positive numbers.";
        result = null;
      });
      return;
    }

    // adjust rate based on saving frequency
    double adjustedPeriod = period;
    if (frequency == 'Daily') adjustedPeriod = period * 7;
    if (frequency == 'Monthly') adjustedPeriod = period / 4;

    double remaining = target - start;
    double weeks = remaining / adjustedPeriod;

    setState(() {
      warning = null;
      result = weeks > 0 ? weeks : 0;
    });
  }

  @override


  @override
  Widget build(BuildContext context) {
    // convert total weeks to years, months, weeks, and days
    int totalDays = ((result ?? 0) * 7).floor();
    int years = totalDays ~/ 365;
    int months = (totalDays % 365) ~/ 30;
    int weeksLeft = ((totalDays % 365) % 30) ~/ 7;
    int daysLeft = ((totalDays % 365) % 30) % 7;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Savings Goal Tracker'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Saving frequency:'),
                    DropdownButton<String>(
                      value: frequency,
                      items: freqOptions.map((f) {
                        return DropdownMenuItem(
                          value: f,
                          child: Text(f),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          frequency = value!;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: targetController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Target Amount'),
                ),
                TextField(
                  controller: periodController,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Savings per period'),
                ),
                TextField(
                  controller: startController,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Starting Balance'),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: calculateWeeks,
                  child: const Text('Calculate'),
                ),
                const SizedBox(height: 16),
                if (warning != null)
                  Text(
                    warning!,
                    style: const TextStyle(color: Colors.red),
                  ),
                if (result != null) ...[
                  Text(
                    'You will reach your goal in ${result!.toStringAsFixed(1)} weeks.', // display total weeks with 1 decimal point
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Or $years years, $months months, $weeksLeft weeks, and $daysLeft days.',
                    style: const TextStyle(fontSize: 15, color: Colors.grey),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
