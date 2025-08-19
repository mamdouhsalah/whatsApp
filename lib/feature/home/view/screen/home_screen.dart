import 'package:flutter/material.dart';
import 'package:whatsapp/feature/home/view/screen/Update_screen.dart';
import 'package:whatsapp/feature/home/view/screen/call_screen.dart';
import 'package:whatsapp/feature/home/view/screen/chats_screen.dart';
import 'package:whatsapp/feature/home/view/screen/group_screen.dart';
import 'package:whatsapp/feature/home/view/widget/custom_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> pages = [
    const ChatsPage(),
    const StatusScreen(),
    const GroupScreen(),
    const CallScreen(),
  ];
  final List<String> titles = ["WhatsApp", "Updates", "Communities", "Calls"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),

      key: _scaffoldKey,
      appBar: AppBar(
        backgroundColor: const Color(0xff075E54),
        title: Text(
          titles[currentIndex],
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          const Icon(Icons.search, color: Colors.white),
          const SizedBox(width: 10),
          const Icon(Icons.camera_alt, color: Colors.white),
          const SizedBox(width: 10),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              _scaffoldKey.currentState?.openEndDrawer();
            },
          ),
          const SizedBox(width: 10),
        ],
      ),

      endDrawer: DrawerWidget(),
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xffFFFFFF),
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xff075E54),
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chats"),
          BottomNavigationBarItem(icon: Icon(Icons.update), label: "Updates"),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: "Communities",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: "Calls"),
        ],
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
