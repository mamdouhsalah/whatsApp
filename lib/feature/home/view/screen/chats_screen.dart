import 'package:flutter/material.dart';
import 'package:whatsapp/feature/home/model/home_model.dart';
import 'package:whatsapp/feature/home/view/screen/archieved_screen.dart';
import 'package:whatsapp/feature/home/view/screen/chat_user_screen.dart';
import 'package:whatsapp/feature/home/view/screen/contact_screen.dart';
import 'package:whatsapp/feature/home/view/widget/custom_widget.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: "search to chat",
                    hintStyle: const TextStyle(color: Colors.white70),
                    prefixIcon: const Icon(Icons.search, color: Colors.white70),
                    filled: true,
                    fillColor: const Color(0xff075E54),
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 10),

                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ArchievedScreen(),
                      ),
                    );
                  },
                  child: Row(
                    children: const [
                      SizedBox(width: 10),
                      Icon(Icons.archive, color: Color(0xff075E54)),
                      SizedBox(width: 15),
                      Text(
                        "Archived Chats",
                        style: TextStyle(
                          color: Color(0xff075E54),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: user.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatUserScreen(user: user[index]),
                      ),
                    );
                  },
                  child: CustomContainer(user: user[index]),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FlotingCustomButton(
        icon: Icon(Icons.chat, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ContactScreen()),
          );
        },
      ),
    );
  }
}
