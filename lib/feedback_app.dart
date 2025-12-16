import 'package:flutter/material.dart';

class FeedbackApp extends StatefulWidget {
  const FeedbackApp({super.key});

  @override
  State<FeedbackApp> createState() => _FeedbackAppState();
}

class _FeedbackAppState extends State<FeedbackApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Feedback Form UI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
        useMaterial3: true,
      ),
      home: FeedbackScreen(),
    );
  }
}

class FeedbackScreen extends StatefulWidget {
  @override
  _FeedbackScreenState createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  final List<int> _starRatings = [1, 2, 3, 4, 5];
  int? _rating;

  void _submitFeedback() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Phản hồi đã được gửi! Họ tên: ${_nameController.text}, Đánh giá: ${_rating ?? 'N/A'} sao'),
        ),
      );
      _nameController.clear();
      _contentController.clear();
      setState(() {
        _rating = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      
      appBar: AppBar(
        title: const Text('Form Gửi Phản Hồi'),
        backgroundColor: Colors.white,
      ),
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Họ tên',
                  prefixIcon: const Icon(Icons.person),
                  border: const OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2.0),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập họ tên.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20.0),
              DropdownButtonFormField<int>(
                value: _rating,
                decoration: InputDecoration(
                  hintText: 'Đánh giá (1-5 sao)',
                  prefixIcon: const Icon(Icons.star), 
                  border: const OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2.0),
                  ),
                ),
                items: _starRatings.map((int star) {
                  return DropdownMenuItem<int>(
                    value: star,
                    child: Text('$star sao'),
                  );
                }).toList(),
                onChanged: (int? newValue) {
                  setState(() {
                    _rating = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Vui lòng chọn số sao đánh giá.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20.0),
              TextFormField(
                controller: _contentController,
                maxLines: 5, 
                decoration: InputDecoration(
                  labelText: 'Nội dung góp ý',
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 50.0), //  icon len goc trai
                    child: Icon(Icons.chat_bubble_outline),
                  ),
                  border: const OutlineInputBorder(),
                  alignLabelWithHint: true,
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2.0),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập nội dung góp ý.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 40.0),

              Center( // nut phan hoi
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.6, 
                  child: ElevatedButton.icon(
                    onPressed: _submitFeedback,
                    icon: const Icon(Icons.send),
                    label: const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        'GỬI PHẢN HỒI',
                        style: TextStyle(fontSize: 15),
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}