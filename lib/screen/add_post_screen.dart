import 'package:flutter/material.dart';

class AddPostScreen extends StatelessWidget {
  // FIX: Constructor is not const
  AddPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('Create a Post', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Share', style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () {},
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(width: 80, height: 80, color: Colors.grey[300], child: const Icon(Icons.image, size: 40, color: Colors.grey)),
                          const SizedBox(width: 16),
                          const Expanded(child: TextField(maxLines: 3, decoration: InputDecoration(hintText: 'Write a caption...', border: InputBorder.none))),
                        ],
                      ),
                    ),
                    const Divider(),
                    _buildOptionRow(icon: Icons.person_outline, title: 'Mention Friends'),
                    const Divider(),
                    _buildOptionRow(icon: Icons.location_on_outlined, title: 'Pin Location'),
                    const Divider(),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOptionRow({required IconData icon, required String title}) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            Icon(icon),
            const SizedBox(width: 16),
            Text(title, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
