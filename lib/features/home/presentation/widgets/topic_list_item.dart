// lib/features/home/presentation/widgets/topic_list_item.dart

import 'package:flutter/material.dart';
import '../../../../data/models/topic_model.dart';
// Helper for role color - A utility we'll define later
Color _getRoleColor(UserRole role) {
  switch (role) {
    case UserRole.elder:
      return Colors.purple;
    case UserRole.official:
      return Colors.orange;
    case UserRole.communityMember:
      return Colors.grey;
  }
}

class TopicListItem extends StatelessWidget {
  final Topic topic;
  const TopicListItem({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0, // Minimal elevation for a clean look (HIG)
      margin: const EdgeInsets.only(bottom: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      child: InkWell(
        onTap: () {
          // MOCK ACTION: Navigate to Topic Detail
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Tapped Topic: ${topic.title}')),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Title - Bold and clear
              Text(
                topic.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),

              // Creator and Role
              Row(
                children: [
                  // Role indicator (e.g., a colored dot)
                  Icon(
                    Icons.circle,
                    size: 8,
                    color: _getRoleColor(topic.creator.role),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${topic.creator.username} • ${topic.creator.role.name.toUpperCase()}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Stats (Votes and Discussions)
              Row(
                children: <Widget>[
                  // Upvotes
                  Icon(Icons.arrow_upward, size: 16, color: Colors.green.shade700),
                  const SizedBox(width: 4),
                  Text('${topic.upvotes}', style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 12),

                  // Downvotes
                  Icon(Icons.arrow_downward, size: 16, color: Colors.blue.shade700),
                  const SizedBox(width: 4),
                  Text('${topic.downvotes}', style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 12),

                  // Discussions
                  Icon(Icons.comment_outlined, size: 16, color: Colors.grey.shade600),
                  const SizedBox(width: 4),
                  Text('${topic.discussionCount} Discussions', style: const TextStyle(fontSize: 14)),
                ],
              ),

              // Topic Status Tag (e.g., Closed, Unpublished)
              if (topic.isClosed) ...[
                const SizedBox(height: 10),
                Chip(
                  label: const Text('CLOSED'),
                  backgroundColor: Colors.red.shade100,
                  labelStyle: TextStyle(color: Colors.red.shade700, fontWeight: FontWeight.bold, fontSize: 10),
                  padding: EdgeInsets.zero,
                )
              ] else if (!topic.isPublished) ...[
                const SizedBox(height: 10),
                Chip(
                  label: const Text('AWAITING APPROVAL'),
                  backgroundColor: Colors.yellow.shade100,
                  labelStyle: TextStyle(color: Colors.yellow.shade800, fontWeight: FontWeight.bold, fontSize: 10),
                  padding: EdgeInsets.zero,
                )
              ],
            ],
          ),
        ),
      ),
    );
  }
}