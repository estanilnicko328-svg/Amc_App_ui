import 'package:flutter/material.dart';
import 'package:socmed/widget/post_card.dart';

class FeedScreen extends StatelessWidget {
  // FIX: Constructor is not const
  FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INSTAVIBE', style: TextStyle(fontFamily: 'Billabong', fontSize: 34.0)),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.send_outlined),onPressed: () {})],
      ),
      body: ListView.builder(
        itemCount: 6,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const StoriesBar();
          }
          return PostCard(username: 'user_handle_${index}');
        },
      ),
    );
  }
}

// ... (Rest of the Story widgets for this file can remain the same)
// StoriesBar can be const
class StoriesBar extends StatelessWidget {
  const StoriesBar({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> storyUsernames = ['angel','barbara','charles','david','emily','frank','grace','henry'];

    return Container(
      height: 110,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: storyUsernames.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const StoryBubble(isMyStory: true, username: 'Your Story');
          }
          return StoryBubble(username: storyUsernames[index - 1]);
        },
      ),
    );
  }
}

class StoryBubble extends StatelessWidget {
  final bool isMyStory;
  final String username;
  const StoryBubble({super.key, this.isMyStory = false, required this.username});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Stack(alignment: Alignment.center, children: [
            Container(
                width: 68, height: 68,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isMyStory ? null : const LinearGradient(colors: [Colors.yellow, Colors.red, Colors.purple], begin: Alignment.topRight, end: Alignment.bottomLeft),
                )),
            Container(
                width: 64, height: 64,
                decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).scaffoldBackgroundColor),
                padding: const EdgeInsets.all(2),
                child: CircleAvatar(backgroundColor: Colors.grey[300], child: Icon(Icons.person, color: Colors.grey[600]))),
            if (isMyStory)
              Positioned(
                  bottom: 0, right: 0,
                  child: Container(
                      decoration: BoxDecoration(color: Colors.purple, shape: BoxShape.circle, border: Border.all(color: Theme.of(context).scaffoldBackgroundColor, width: 2)),
                      child: const Icon(Icons.add, color: Colors.white, size: 16)))
          ]),
          const SizedBox(height: 5),
          Text(username, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
