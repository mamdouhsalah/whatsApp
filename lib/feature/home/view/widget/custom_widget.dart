import 'package:flutter/material.dart';
import 'package:whatsapp/feature/home/model/home_model.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key, required this.user});
  final userModel user;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: user.statuas
              ? CircleAvatar(
                  backgroundColor: Colors.green,
                  radius: 22,
                  child: CircleAvatar(
                    radius: 20,
                    child: ClipOval(child: user.image),
                  ),
                )
              : CircleAvatar(radius: 22, child: ClipOval(child: user.image)),

          title: Text(
            user.name,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),

          subtitle: Row(
            children: [
              user.icon,
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  user.lastMessage,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),

          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              user.isOnline,
              const SizedBox(height: 4),
              Text(
                user.lastOnline,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        const Divider(endIndent: 15, indent: 15, thickness: 1.2),
      ],
    );
  }
}

Widget buildFilterButton(String text, bool isSelected, VoidCallback onTap) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xff075E54) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontSize: 14,
        ),
      ),
    ),
  );
}

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => DrawerWidgetState();
}

class DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,

      child: SizedBox(
        width: 150,
        height: 250,
        child: Material(
          elevation: 8,
          child: ListView(
            children: const [
              ListTile(leading: Icon(Icons.settings), title: Text("Settings")),
              ListTile(leading: Icon(Icons.info), title: Text("About")),
              ListTile(leading: Icon(Icons.logout), title: Text("Logout")),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomContainerGroup extends StatelessWidget {
  const CustomContainerGroup({super.key, required this.group});
  final groupModel group;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: CircleAvatar(
            radius: 22,
            child: CircleAvatar(
              radius: 20,
              child: ClipOval(child: group.image),
            ),
          ),

          title: Text(
            group.name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),

          subtitle: Text(
            group.lastMessage,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),

          trailing: group.icon,
        ),
        const Divider(endIndent: 15, indent: 15, thickness: 1.2),
      ],
    );
  }
}

class FlotingCustomButton extends StatelessWidget {
  const FlotingCustomButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  final Icon icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: const Color(0xff075E54),
      onPressed: onPressed,
      child: icon,
    );
  }
}
