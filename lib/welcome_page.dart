import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  bool isSwitch = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome To Laundry Man"),
        backgroundColor: Colors.orangeAccent,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: ListView(
        children: [
          Image.asset("img/sample.jpg"),
          Divider(),
          Container(
            width: double.infinity,
            color: Colors.white70,
            child: Center(
              child: Text(
                "Hey Am Panda",
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isSwitch ? Colors.yellowAccent : Colors.white70,
            ),
            onPressed: () {
              debugPrint("Panda Has been fed");
            },
            child: Text("Click here to Feed Me"),
          ),
          SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {
              debugPrint("Donated 1\$ to the Panda Foundation!!");
            },
            child: Text("Donate \$"),
          ),

          TextButton(
            onPressed: () {
              debugPrint("Donate 5\$ to the Zoo");
            },
            child: Text("5\$ donated to the Panda foundation"),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              debugPrint("Gracias!! 🙏");
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.donut_large, color: Colors.blueAccent),
                Text("Hey There Thank You!!"),
                Icon(Icons.donut_large, color: Colors.blueAccent),
              ],
            ),
          ),
          Switch(
            value: isSwitch,
            onChanged: (bool newBool) {
              setState(() {
                isSwitch = newBool;
              });
            },
          ),
          Checkbox(
            value: isSwitch,
            onChanged: (bool? isChecked) {
              setState(() {
                isSwitch = isChecked!;
              });
            },
          ),
          Container(
            child: CachedNetworkImage(
              imageUrl:
                  "https://cdn.pixabay.com/photo/2024/03/27/11/09/ai-generated-8658898_1280.jpg",
              placeholder: (context, url) =>
                  const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
          ),
        ],
      ),
    );
  }
}
