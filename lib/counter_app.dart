import 'package:flutter/material.dart';


class _CounterAppState extends State<counterApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Counter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
     
      debugShowCheckedModeBanner: false, 
    
      home: const counterApp(), 
    );
  }
}


class counterApp extends StatefulWidget {
  const counterApp({super.key});

  @override
  State<counterApp> createState() => _CounterAppState();
}

class CounterAppState extends State<counterApp> {
  
  
  int _counter = 0;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }
  Color _getTextColor() {
    if (_counter > 0) {
      return Colors.red; 
    } else if (_counter < 0) {
      return Colors.blue; 
    } else {
      return Colors.black; 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập thực hành số 1'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column( //swp xep cac widget teho cot doc
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Giá trị hiện tại:',
              style: TextStyle(fontSize: 24),
            ),
            Text(
              '$_counter', 
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: _getTextColor(), // mau sac dong
              ),
            ),
            const SizedBox(height: 30), 
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center, //can giua cac nut
              children: [
                 ElevatedButton( // giam
                  onPressed: _decrementCounter, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('- Giảm'),
                ),
                
                const SizedBox(width: 15), 
                ElevatedButton(
                  onPressed: _resetCounter, // ham reset
                  child: const Text('Reset'),
                ),

                const SizedBox(width: 15), 
                ElevatedButton(
                  onPressed: _incrementCounter, // ham tăng
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('+ Tăng'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}