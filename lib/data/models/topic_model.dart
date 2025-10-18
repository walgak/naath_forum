// 1. Define the UserRole enum
enum UserRole {
  communityMember,
  official,
  elder,
}

// 2. Define the User class
class User {
  final int id;
  final String username;
  final UserRole role;

  User({required this.id, required this.username, this.role = UserRole.communityMember});
}

// 3. Define the Topic class
class Topic {
  final int id;
  final String title;
  final String body;
  final User creator;
  final DateTime createdAt;
  final int upvotes;
  final int downvotes;
  final int discussionCount;
  final bool isPublished;
  final bool isClosed; // Based on our closing logic

  Topic({
    required this.id,
    required this.title,
    required this.body,
    required this.creator,
    required this.createdAt,
    this.upvotes = 0,
    this.downvotes = 0,
    this.discussionCount = 0,
    this.isPublished = true,
    this.isClosed = false,
  });
}