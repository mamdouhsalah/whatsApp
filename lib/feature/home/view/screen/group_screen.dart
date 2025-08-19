import 'package:flutter/material.dart';
import 'package:whatsapp/feature/home/model/home_model.dart';
import 'package:whatsapp/feature/home/view/screen/group_details.dart';

class GroupScreen extends StatefulWidget {
  const GroupScreen({super.key});

  @override
  State<GroupScreen> createState() => _GroupScreenState();
}

class _GroupScreenState extends State<GroupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: group.length + 2,
        itemBuilder: (context, index) {
          if (index == 0) {
            return ListTile(
              leading: const CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey,
                child: Icon(Icons.group_add_sharp, color: Colors.white),
              ),
              title: const Text(
                "Create new group",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
              onTap: () {},
            );
          } else if (index == 1) {
            return const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Your groups",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            );
          } else {
            final item = group[index - 2];
            return ListTile(
              leading: CircleAvatar(
                radius: 22,
                child: ClipOval(child: item.image),
              ),
              title: Text(
                item.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              trailing: item.icon,
              subtitle: Text(item.lastMessage, overflow: TextOverflow.ellipsis),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ChatGroupScreen(group: item, users: user[index]),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
