import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(BudgetAIApp());

class BudgetAIApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Budget AI Coach',
      theme: ThemeData(primarySwatch: Colors.green),
      home: BudgetPage(),
    );
  }
}

class BudgetPage extends StatefulWidget {
  @override
  _BudgetPageState createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  final incomeController = TextEditingController();
  final expenseController = TextEditingController();
  String suggestion = '';

  Future<void> fetchSuggestion() async {
    final url = Uri.parse('http://10.0.2.2:5000/api/suggest');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'income': double.tryParse(incomeController.text) ?? 0,
          'expenses': double.tryParse(expenseController.text) ?? 0,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          suggestion = data['suggestion'];
        });
      } else {
        setState(() {
          suggestion = 'Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        suggestion = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Budget AI Coach')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: incomeController,
              decoration: InputDecoration(labelText: 'Monthly Income'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: expenseController,
              decoration: InputDecoration(labelText: 'Monthly Expenses'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: fetchSuggestion, child: Text('Get Tips')),
            SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  suggestion,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
