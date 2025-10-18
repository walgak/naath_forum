import 'package:flutter/material.dart';
import '../../../../data/mock/mock_data.dart'; // Import the mock data
import '../widgets/topic_list_item.dart';

class TopicFeedScreen extends StatelessWidget {
  const TopicFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Filter out unpublished topics for a regular user's feed
    final publishedTopics = mockTopics.where((t) => t.isPublished).toList();

    return Scaffold(
      // Large Title App Bar (HIG Style)
      appBar: AppBar(
        title: const Text('Topics'),
        actions: [
          // Action button for creating a new topic
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Colors.blue),
            onPressed: () {
              // MOCK ACTION: Open Topic Creation modal
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Open New Topic Form')),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: publishedTopics.length,
        itemBuilder: (context, index) {
          final topic = publishedTopics[index];
          return TopicListItem(topic: topic);
        },
      ),
      // Future: We will use a TabBar here for main navigation (Topics, Approval Queue, Profile)
    );
  }
}