import 'package:flutter/material.dart';

class FormApp extends StatefulWidget {
  const FormApp({super.key});

  @override
  State<FormApp> createState() => _FormAppState();
}

class _FormAppState extends State<FormApp> {
   final _formKey = GlobalKey<FormState>();
   bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Form Đăng nhập"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Tên người dùng',
                  hintText: 'Vui lòng nhập tên người dùng',
                  border: OutlineInputBorder(),
                ),
               
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tên!';
                  }
                  return null; 
                },
              ),
              SizedBox(height: 16), 

              TextFormField(
                obscureText: _isObscure, 
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  hintText: 'Vui lòng nhập mật khẩu',
                  border: OutlineInputBorder(),
                
                  suffixIcon: IconButton(
                    icon: Icon(
                     
                      _isObscure ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                   
                      setState(() {
                        _isObscure = !_isObscure;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập mật khẩu!';
                  }
                  if (value.length < 6) {
                    return 'Mật khẩu phải có ít nhất 6 ký tự';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24), 

              ElevatedButton(
                onPressed: () {
                 
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Đăng nhập thành công')),
                    );
                  }
                },
                child: Text ('Đăng nhập'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 48), 
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}