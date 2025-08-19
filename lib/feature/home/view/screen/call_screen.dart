import 'package:flutter/material.dart';
import 'package:whatsapp/feature/home/model/home_model.dart';
import 'package:whatsapp/feature/home/view/screen/contact_screen.dart';

class CallScreen extends StatefulWidget {
  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  @override
  Widget build(BuildContext context) {
    final List<userModel> statusList = user
        .where((e) => e.statuas == false)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 20,
              backgroundColor: Color(0xff075E54),
              child: const Icon(Icons.favorite_rounded, color: Colors.white),
            ),
            title: Text(
              "Add to favorites",
              style: TextStyle(color: Colors.black, fontSize: 16),
            ),
            onTap: () {},
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Recent calls",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          ...statusList.map(
            (e) => ListTile(
              trailing: Icon(Icons.call, color: Colors.green),
              leading: CircleAvatar(
                radius: 25,
                backgroundImage: (e.image as Image).image,
              ),
              title: Text(
                e.name,
                style: const TextStyle(color: Colors.black, fontSize: 16),
              ),
              subtitle: Row(
                children: [
                  Text(
                    e.lastOnline,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
              onTap: () {},
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff075E54),
        child: const Icon(Icons.call, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ContactScreen()),
          );
        },
      ),
    );
  }
}
