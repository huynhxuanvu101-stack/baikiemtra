import 'package:flutter/material.dart';

class BmiApp extends StatefulWidget {
  const BmiApp({super.key});

  @override
  State<BmiApp> createState() => _BmiAppState();
}

class _BmiAppState extends State<BmiApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: BMICalculatorScreen(),
    );
  }
}


class BMICalculatorScreen extends StatefulWidget {
  @override
  _BMICalculatorScreenState createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<BMICalculatorScreen> {
  
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

 
  String _bmiResult = 'Nhập chiều cao và cân nặng';
  String _bmiClassification = '';
  Color _resultColor = Colors.black;

  
  void _calculateBMI() {
   
    final double? height = double.tryParse(_heightController.text);
    final double? weight = double.tryParse(_weightController.text);

    
    if (height == null || weight == null || height <= 0 || weight <= 0) {
      setState(() {
        _bmiResult = 'Vui lòng nhập giá trị hợp lệ';
        _bmiClassification = '';
        _resultColor = Colors.red;
      });
      return;
    }

   
    // ct: cân nặng (kg) / (chiều cao (m) * chiều cao (m)
    final double heightInMeters = height / 100;
    final double bmi = weight / (heightInMeters * heightInMeters);

    
    String classification; //phan loai bmi
    Color color;

    if (bmi < 18.5) {
      classification = 'Thiếu cân';
      color = Colors.blue;
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      classification = 'Bình thường';
      color = Colors.green;
    } else if (bmi >= 25.0 && bmi <= 29.9) {
      classification = 'Thừa cân';
      color = Colors.orange;
    } else {
      classification = 'Béo phì';
      color = Colors.red;
    }

    
    setState(() { //update thai state của Widget
      _bmiResult = 'BMI: ${bmi.toStringAsFixed(2)}'; // Làm tròn 2 chữ số thập phân
      _bmiClassification = 'Phân loại: $classification';
      _resultColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tính BMI (Flutter)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Chiều cao (cm)',
                hintText: 'Ví dụ: 175',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16.0),
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Cân nặng (kg)',
                hintText: 'Ví dụ: 70',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 24.0),
           
            ElevatedButton(
              onPressed: _calculateBMI,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  'TÍNH BMI',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            SizedBox(height: 40.0),
            Divider(thickness: 2),
            SizedBox(height: 20.0),

            Text(
              _bmiResult,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: _resultColor,
              ),
            ),
            SizedBox(height: 8.0),
           
            Text(
              _bmiClassification,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: _resultColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}