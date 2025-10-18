import '../models/topic_model.dart';

// Mock Users
final User mockElder = User(id: 1, username: 'ElderWisdom', role: UserRole.elder);
final User mockOfficial = User(id: 2, username: 'OfficialVoice', role: UserRole.official);
final User mockMember = User(id: 3, username: 'NewCommunityMember', role: UserRole.communityMember);

// Mock Topics
final List<Topic> mockTopics = [
  Topic(
    id: 101,
    title: 'Proposal for New Community Garden',
    body: 'We are seeking support for a new community garden project near the central plaza...',
    creator: mockElder,
    createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    upvotes: 85,
    downvotes: 3,
    discussionCount: 42,
  ),
  Topic(
    id: 102,
    title: 'Annual Budget Review Q3 2024',
    body: 'The official budget for the third quarter is now open for public review and comments.',
    creator: mockOfficial,
    createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 10)),
    upvotes: 120,
    downvotes: 8,
    discussionCount: 98,
  ),
  Topic(
    id: 103,
    title: 'Question about Local Library Hours',
    body: 'Has anyone noticed the library hours seem to be inconsistent lately?',
    creator: mockMember,
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    upvotes: 15,
    downvotes: 10,
    discussionCount: 25,
    isPublished: false, // Example of an unpublished member topic
  ),
];