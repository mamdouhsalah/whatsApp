import 'package:flutter/material.dart';
import 'package:whatsapp/gen/assets.gen.dart';

class userModel {
  final String name;
  final Widget image;
  final String lastOnline;
  final Icon isOnline;
  final String lastMessage;
  final Icon icon;
  final bool statuas;

  userModel({
    required this.statuas,
    required this.isOnline,
    required this.icon,
    required this.name,
    required this.lastMessage,
    required this.image,
    required this.lastOnline,
  });
}

List<userModel> user = [
  userModel(
    icon: const Icon(Icons.done_all_outlined, color: Colors.green),
    name: 'me',
    isOnline: Icon(Icons.trip_origin_outlined, color: Colors.green, size: 15),
    lastMessage: 'react for your message 👍',
    image: Assets.me.image(),
    lastOnline: "online",
    statuas: true,
  ),
  userModel(
    icon: Icon(Icons.done),
    name: 'Eng Mohamed',
    isOnline: const Icon(
      Icons.trip_origin_outlined,
      color: Colors.black,
      size: 15,
    ),
    lastMessage: 'Your task is very good',
    image: Assets.non.image(),
    lastOnline: "16/8 Am",
    statuas: false,
  ),
  userModel(
    isOnline: const Icon(
      Icons.trip_origin_outlined,
      color: Colors.green,
      size: 15,
    ),

    icon: const Icon(Icons.done_all_outlined, color: Colors.blue),
    name: 'Noor',
    lastMessage: 'react for your message ❤️',
    image: Assets.noor.image(),
    lastOnline: 'online',
    statuas: true,
  ),
  userModel(
    icon: const Icon(Icons.done_all_outlined, color: Colors.blue),
    isOnline: const Icon(
      Icons.trip_origin_outlined,
      color: Colors.black,
      size: 15,
    ),

    name: 'Dr salma',
    lastMessage: "I'm in hospital",
    image: Assets.salma.image(),
    lastOnline: "10 pm",
    statuas: true,
  ),
  userModel(
    icon: const Icon(Icons.done_all_outlined, color: Colors.green),
    name: 'Ali',
    lastMessage: 'My bro ❤️   ',
    image: Assets.me.image(),
    isOnline: const Icon(
      Icons.trip_origin_outlined,
      color: Colors.black,
      size: 15,
    ),
    statuas: false,

    lastOnline: "2:45 pm",
  ),
  userModel(
    icon: const Icon(Icons.done_all_outlined, color: Colors.blue),
    name: 'Fatma',
    isOnline: const Icon(
      Icons.trip_origin_outlined,
      color: Colors.black,
      size: 15,
    ),

    lastMessage: 'send photo to you 📷',
    image: Assets.non.image(),
    lastOnline: "14/6",
    statuas: false,
  ),

  userModel(
    icon: Icon(Icons.done),
    name: 'Eng Mohamed',
    isOnline: const Icon(
      Icons.trip_origin_outlined,
      color: Colors.black,
      size: 15,
    ),
    lastMessage: 'Your task is very good',
    image: Assets.non.image(),
    lastOnline: "20/7",
    statuas: false,
  ),
  userModel(
    icon: Icon(Icons.done),
    name: 'Ahmed',
    isOnline: const Icon(
      Icons.trip_origin_outlined,
      color: Colors.black,
      size: 15,
    ),
    lastMessage: 'react for your message 👍',
    image: Assets.non.image(),
    lastOnline: "1/8 ",
    statuas: false,
  ),

  userModel(
    icon: Icon(Icons.done),
    name: 'khaled',
    isOnline: const Icon(
      Icons.trip_origin_outlined,
      color: Colors.black,
      size: 15,
    ),
    lastMessage: 'My name is khaled',
    image: Assets.non.image(),
    lastOnline: "9/5",
    statuas: false,
  ),
];

class groupModel {
  final String name;
  final Widget image;
  final String lastMessage;
  final Icon icon;

  groupModel({
    required this.icon,
    required this.name,
    required this.lastMessage,
    required this.image,
  });
}

List<groupModel> group = [
  groupModel(
    icon: Icon(Icons.notifications_off),
    name: 'Flutter 4',
    image: Assets.non.image(),
    lastMessage: 'flutter group NTI',
  ),
  groupModel(
    icon: Icon(Icons.plus_one_sharp),
    name: 'NTI mobile app',
    image: Assets.non.image(),
    lastMessage: 'new message from flutter group NTI',
  ),
];
