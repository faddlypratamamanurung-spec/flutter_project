import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(MyApp());
}

class ChatData {
  final String name;
  final String message;
  final String month;
  ChatData({required this.name, required this.message, required this.month});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<ChatData> chatList = [
    ChatData(
        name: 'Faddly Manurung',
        message: 'Hi saya Faddly Manurung',
        month: 'Januari'),
    ChatData(name: 'Hendra', message: 'Halo Faddly', month: 'Februari'),
    ChatData(name: 'Kharisma', message: 'Halo Faddly', month: 'Maret'),
    ChatData(name: 'Dwi', message: 'Halo Faddly', month: 'April'),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Chat Item"),
        ),
        backgroundColor: Colors.white,
        body: ListView.builder(
          itemCount: chatList.length,
          itemBuilder: (context, index) {
            final chat = chatList[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginPage(name: chat.name),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  color: Color(0xFFB3E5FC),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.red, width: 2),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Colors.redAccent,
                      backgroundImage: AssetImage('images/avatar.jpg'),
                      radius: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            chat.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.check, size: 16),
                              const SizedBox(width: 4),
                              Text(chat.message),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      chat.month,
                      style: const TextStyle(
                        color: Colors.blueAccent,
                        fontStyle: FontStyle.italic,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
