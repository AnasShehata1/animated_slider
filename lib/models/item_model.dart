import 'package:flutter/cupertino.dart';

class ItemModel {
  final String title;
  final Icon icon;

  ItemModel({required this.title, required this.icon});
}

List<ItemModel> items = [
  ItemModel(title: 'Room', icon: const Icon(CupertinoIcons.lightbulb)),
  ItemModel(title: 'Hall', icon: const Icon(CupertinoIcons.lightbulb)),
  ItemModel(title: 'Kitchen', icon: const Icon(CupertinoIcons.lightbulb)),
  ItemModel(title: 'Kitchen', icon: const Icon(CupertinoIcons.lightbulb)),
];
