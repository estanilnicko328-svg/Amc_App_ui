import 'package:flutter/material.dart';

// 1. FIX: Convert to StatefulWidget to manage button states
class PostCard extends StatefulWidget {
  // 2. FIX: Add a final variable to accept a username
  final String username;

  // Update the constructor to require the username
  const PostCard({super.key, required this.username});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  // State variables for interactive buttons
  bool _isLiked = false;
  bool _isBookmarked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.withOpacity(0.2), width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- POST HEADER ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.grey,
                  backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=2680&auto=format&fit=crop'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    // Use the dynamic username from the widget
                    widget.username,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // 3. FIX: Replace placeholder with a real network image
          Image.network(
            'https://picsum.photos/seed/${widget.username}/600/600',
            height: MediaQuery.of(context).size.width,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: MediaQuery.of(context).size.width,
                color: Colors.grey[300],
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: MediaQuery.of(context).size.width,
                color: Colors.grey[300],
                child: Center(
                  child: Icon(Icons.error_outline, color: Colors.grey[600], size: 50),
                ),
              );
            },
          ),


          // --- ICON ROW ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    color: _isLiked ? Colors.red : null,
                    size: 28,
                  ),
                  onPressed: () {
                    setState(() {
                      _isLiked = !_isLiked;
                    });
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.chat_bubble_outline, size: 28),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.send_outlined, size: 28),
                  onPressed: () {},
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(
                    _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 28,
                  ),
                  onPressed: () {
                    setState(() {
                      _isBookmarked = !_isBookmarked;
                    });
                  },
                ),
              ],
            ),
          ),

          // --- CAPTION AND COMMENTS AREA ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('1,234 likes', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4.0),
                RichText(
                  text: TextSpan(
                    // 4. FIX: Use theme text style for dark mode compatibility
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: [
                      TextSpan(
                        // Use the dynamic username here too
                        text: '${widget.username} ',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const TextSpan(
                        text: 'This is a beautiful picture! Flutter is amazing. #flutterdev #uiux',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'View all 55 comments',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 4),
                const Text(
                  '1 hour ago',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
