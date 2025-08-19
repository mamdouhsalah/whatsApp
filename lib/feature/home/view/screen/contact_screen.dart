import 'package:flutter/material.dart';
import 'package:whatsapp/feature/home/model/home_model.dart';
import 'package:whatsapp/feature/home/view/screen/chat_user_screen.dart';
import 'package:whatsapp/feature/home/view/widget/custom_widget.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        backgroundColor: const Color(0xff075E54),
        title: const Text(
          "New chat",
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
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              _scaffoldKey.currentState?.openEndDrawer();
            },
          ),
        ],
      ),

      endDrawer: DrawerWidget(),

      body: ListView.builder(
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
    );
  }
}
