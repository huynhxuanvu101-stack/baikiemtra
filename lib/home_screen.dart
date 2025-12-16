import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> courses = const [
    {
      "title": "XML và Ứng dụng - Nhóm 1",
      "teacher": "Instructor: Dũng Nguyễn",
      "color": Colors.lightBlueAccent,
      
      
    },
    {
      "title": "Lập trình ứng dụng di động - Nhóm 6",
      "teacher": "Instructor: Dũng Nguyễn",
      "color": Colors.orangeAccent,
      
    },
    {
      "title": "Lập trình ứng dụng di động - Nhóm 5",
      "teacher": "Instructor: Dũng Nguyễn",
      "color": Colors.greenAccent,
      
    },
    {
      "title": "Lập trình ứng dụng di động - Nhóm 4",
      "teacher": "Instructor: Dũng Nguyễn",
      "color": Colors.purpleAccent,
      
    },
    {
      "title": "Lập trình ứng dụng di động - Nhóm 3",
      "teacher": "Instructor: Dũng Nguyễn",
      "color": Colors.redAccent,
      
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "My Classroom",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
           
            children: List.generate(
              courses.length, 
              (index) => buildCourseItem(index), 
            ),
          ),
        ),
      ),
    );
  }

  
  Widget buildCourseItem(int index) {
    
    final course = courses[index];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: course['color'],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black26.withOpacity(0.15),
            blurRadius: 5,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course['title'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  course['teacher'],
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
         
          const Icon(Icons.more_vert, color: Colors.black54),
        ],
      ),
    );
  }
}