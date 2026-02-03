import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  final String name;
  const LoginPage({Key? key, required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(name),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: Color(0xFFFAF6FF),
      body: Center(
        child: Text(
          'Halo $name',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
