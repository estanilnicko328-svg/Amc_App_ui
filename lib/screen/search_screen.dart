import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // The AppBar will contain our custom search bar
        title: SizedBox(
          height: 40, // Give the search bar a defined height
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              prefixIcon: const Icon(Icons.search),
              // Style the search bar
              filled: true,
              fillColor: Theme.of(context).brightness == Brightness.light
                  ? Colors.grey[200]
                  : Colors.grey[800],
              contentPadding: const EdgeInsets.all(0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none, // No border
              ),
            ),
          ),
        ),
      ),
      // The body will be a scrollable grid of posts
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 posts per row
          crossAxisSpacing: 2, // Spacing between posts horizontally
          mainAxisSpacing: 2, // Spacing between posts vertically
        ),
        itemCount: 30, // Let's show 30 placeholder posts
        itemBuilder: (context, index) {
          // Each item in the grid is a simple placeholder
          return Container(
            color: Colors.grey[300],
            child: Center(
              child: Icon(
                Icons.image,
                color: Colors.grey[600],
              ),
            ),
          );
        },
      ),
    );
  }
}
