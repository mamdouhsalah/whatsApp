import 'package:flutter/material.dart';
import 'package:whatsapp/feature/home/model/home_model.dart';
import 'package:whatsapp/feature/home/view/screen/StatusDetailScreen.dart';
import 'package:whatsapp/feature/home/view/screen/contact_screen.dart';
import 'package:whatsapp/gen/assets.gen.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<userModel> statusList = user
        .where((e) => e.statuas == true)
        .toList();

    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),

      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: Assets.me.image().image,
            ),
            title: const Text(
              "My status",
              style: TextStyle(color: Colors.black, fontSize: 16),
            ),
            subtitle: const Text(
              "last update recently",
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StatusDetailScreen(
                    name: "My status",
                    image: Assets.me.image().image,
                  ),
                ),
              );
            },
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Recent updates",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          ...statusList.map(
            (e) => ListTile(
              leading: CircleAvatar(
                radius: 25,
                backgroundImage: (e.image as Image).image,
              ),
              title: Text(
                e.name,
                style: const TextStyle(color: Colors.black, fontSize: 16),
              ),
              subtitle: Text(
                e.lastOnline,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StatusDetailScreen(
                      name: e.name,
                      image: (e.image as Image).image,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff075E54),
        child: const Icon(Icons.camera_alt, color: Colors.white),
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
