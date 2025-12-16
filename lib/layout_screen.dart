import 'package:flutter/material.dart';


const List<String> _placeImages = [
 'https://images.unsplash.com/photo-1465146344425-f00d5f5c8f07?q=80&w=1176&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
 'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8dGhpJUMzJUFBbiUyMG5oaSVDMyVBQW58ZW58MHx8MHx8fDA%3D', 
 'https://images.unsplash.com/photo-1421789665209-c9b2a435e3dc?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fHRoaSVDMyVBQW4lMjBuaGklQzMlQUFufGVufDB8fDB8fHww', 
 'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTJ8fHRoaSVDMyVBQW4lMjBuaGklQzMlQUFufGVufDB8fDB8fHww', 
 
];

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Layout Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  
Widget _placeCard(String imagePath) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(15), 
    child: Image.network( 
      imagePath, 
      fit: BoxFit.cover, 
      
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      // Có thể thêm widget error builder nếu ảnh không tải được:
      errorBuilder: (context, error, stackTrace) {
        return const Center(child: Icon(Icons.error));
      },
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF4FB), 
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            
              Row(
                
                mainAxisAlignment: MainAxisAlignment.end, 
                children: [
                  
                  IconButton(
                    icon: const Icon(
                      Icons.notifications_none, 
                      color: Colors.black87, 
                      size: 28
                    ),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 8),
                 
                  IconButton(
                    icon: const Icon(
                      Icons.star_outline, 
                      color: Colors.black87, 
                      size: 28
                    ),
                    onPressed: () {},
                  ),
                ],
              ),

              const SizedBox(height: 20),

              
              RichText(
                text: const TextSpan(
                  style: TextStyle(color: Colors.black, fontFamily: 'Roboto'),
                  children: [
                    TextSpan(
                      text: 'Welcome,\n',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: 'Charlie',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              
              TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                  hintText: 'Search',
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
                  
                  enabledBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.all(Radius.circular(30.0)),
                    borderSide: BorderSide(color: Colors.blue.shade300, width: 1.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.all(Radius.circular(30.0)),
                    borderSide: BorderSide(color: Colors.blue.shade500, width: 1.5),
                  ),
                ),
              ),

              const SizedBox(height: 25),

             
              const Text(
                "Saved Places",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 15),

              
              Expanded( 
                child: GridView.count(
                  crossAxisCount: 2, 
                  crossAxisSpacing: 15.0, 
                  mainAxisSpacing: 15.0, 
                  childAspectRatio: 1.0, 
                  children: _placeImages.map((path) => _placeCard(path)).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}