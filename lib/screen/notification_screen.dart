import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample notifications data
    final List<Map<String, dynamic>> notifications = [
      {
        'user': 'angel',
        'action': 'liked your post',
        'time': '2 minutes ago',
        'avatar': 'https://i.pravatar.cc/150?img=1',
      },
      {
        'user': 'barbara',
        'action': 'started following you',
        'time': '15 minutes ago',
        'avatar': 'https://i.pravatar.cc/150?img=5',
      },
      {
        'user': 'charles',
        'action': 'commented on your post',
        'time': '1 hour ago',
        'avatar': 'https://i.pravatar.cc/150?img=3',
      },
      {
        'user': 'diana',
        'action': 'shared your post',
        'time': '2 hours ago',
        'avatar': 'https://i.pravatar.cc/150?img=9',
      },
      {
        'user': 'edward',
        'action': 'sent you a message',
        'time': '3 hours ago',
        'avatar': 'https://i.pravatar.cc/150?img=12',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Notifications', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(notification['avatar']),
              radius: 24,
            ),
            title: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.white),
                children: [
                  TextSpan(
                    text: notification['user'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text: ' ${notification['action']}',
                  ),
                ],
              ),
            ),
            subtitle: Text(
              notification['time'],
              style: TextStyle(color: Colors.grey[500]),
            ),
            trailing: notification['action'].contains('liked') ||
                    notification['action'].contains('shared')
                ? const Icon(Icons.favorite, color: Colors.red, size: 20)
                : notification['action'].contains('commented')
                    ? const Icon(Icons.comment, color: Colors.blue, size: 20)
                    : notification['action'].contains('following')
                        ? const Icon(Icons.person_add, color: Colors.green, size: 20)
                        : null,
          );
        },
      ),
    );
  }
}

