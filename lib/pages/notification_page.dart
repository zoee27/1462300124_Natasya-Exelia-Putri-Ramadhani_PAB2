import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notification")),

      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("New article available"),
          ),

          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Favorite saved"),
          ),
        ],
      ),
    );
  }
}
