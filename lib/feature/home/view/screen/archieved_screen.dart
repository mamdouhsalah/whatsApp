import 'package:flutter/material.dart';
import 'package:whatsapp/feature/home/model/home_model.dart';
import 'package:whatsapp/feature/home/view/screen/chat_user_screen.dart';
import 'package:whatsapp/feature/home/view/widget/custom_widget.dart';

class ArchievedScreen extends StatefulWidget {
  const ArchievedScreen({super.key});

  @override
  State<ArchievedScreen> createState() => _ArchievedScreenState();
}

class _ArchievedScreenState extends State<ArchievedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),

      appBar: AppBar(
        backgroundColor: const Color(0xff075E54),
        title: const Text(
          "Archieved Chats",
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: 1,
        itemBuilder: (context, i) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatUserScreen(user: user[1]),
                ),
              );
            },
            child: CustomContainer(user: user[1]),
          );
        },
      ),
    );
  }
}
