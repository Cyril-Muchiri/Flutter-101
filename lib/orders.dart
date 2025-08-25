import 'package:flutter/material.dart';

 int itemCount=100;

class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount : itemCount,
      itemBuilder: (BuildContext context, int index) {
      
        return ListTile(onTap: () {
          debugPrint("Item : ${index + 1} selected!!");
        },title: Text("Item : ${index + 1}"),leading: Icon(Icons.mail),trailing: Icon(Icons.check),);
      },
    );
  }
}