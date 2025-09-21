import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/utils.dart';

class FirestoreDataSeeder {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Seeds the Firestore database with initial test data
  static Future<void> seedInitialData() async {
    try {
      Logger.info('Starting Firestore data seeding...', 'FIRESTORE');
      
      await Future.wait([
        _seedUsers(),
        _seedEvents(),
        _seedTeams(),
        _seedStreams(),
      ]);
      
      Logger.info('✅ Firestore data seeding completed successfully', 'FIRESTORE');
    } catch (e) {
      Logger.error('❌ Firestore data seeding failed: $e', 'FIRESTORE');
      rethrow;
    }
  }

  /// Seeds sample users
  static Future<void> _seedUsers() async {
    try {
      Logger.info('Seeding users...', 'FIRESTORE');
      
      final users = [
        {
          'email': 'john.doe@example.com',
          'displayName': 'John Doe',
          'photoUrl': null,
          'isEmailVerified': true,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          'preferences': {
            'notifications': true,
            'theme': 'light',
            'language': 'en',
          },
        },
        {
          'email': 'jane.smith@example.com',
          'displayName': 'Jane Smith',
          'photoUrl': null,
          'isEmailVerified': true,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          'preferences': {
            'notifications': false,
            'theme': 'dark',
            'language': 'en',
          },
        },
        {
          'email': 'mike.wilson@example.com',
          'displayName': 'Mike Wilson',
          'photoUrl': null,
          'isEmailVerified': true,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          'preferences': {
            'notifications': true,
            'theme': 'light',
            'language': 'en',
          },
        },
        {
          'email': 'sarah.johnson@example.com',
          'displayName': 'Sarah Johnson',
          'photoUrl': null,
          'isEmailVerified': false,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          'preferences': {
            'notifications': true,
            'theme': 'light',
            'language': 'en',
          },
        },
      ];

      for (int i = 0; i < users.length; i++) {
        final userId = 'user_${i + 1}';
        await _firestore.collection('users').doc(userId).set(users[i]);
        Logger.info('Created user: $userId', 'FIRESTORE');
      }
      
      Logger.info('✅ Users seeded successfully', 'FIRESTORE');
    } catch (e) {
      Logger.error('❌ Failed to seed users: $e', 'FIRESTORE');
      rethrow;
    }
  }

  /// Seeds sample events/challenges
  static Future<void> _seedEvents() async {
    try {
      Logger.info('Seeding events...', 'FIRESTORE');
      
      final now = DateTime.now();
      final events = [
        {
          'title': 'Q1 Sales Challenge 2024',
          'description': 'Compete in our quarterly sales challenge and win amazing prizes!',
          'status': 'ongoing',
          'type': 'sales',
          'startDate': Timestamp.fromDate(now.subtract(const Duration(days: 5))),
          'endDate': Timestamp.fromDate(now.add(const Duration(days: 25))),
          'participants': ['user_1', 'user_2', 'user_3'],
          'prize': 'MacBook Pro 16"',
          'rules': [
            'Minimum 10 sales required',
            'All sales must be documented',
            'No fake leads allowed',
          ],
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
        {
          'title': 'Customer Satisfaction Excellence',
          'description': 'Focus on delivering exceptional customer experiences',
          'status': 'ongoing',
          'type': 'customer_service',
          'startDate': Timestamp.fromDate(now.subtract(const Duration(days: 10))),
          'endDate': Timestamp.fromDate(now.add(const Duration(days: 20))),
          'participants': ['user_2', 'user_4'],
          'prize': 'iPad Pro',
          'rules': [
            'Maintain 95%+ satisfaction rating',
            'Complete all follow-ups within 24 hours',
            'Document all customer interactions',
          ],
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
        {
          'title': 'Lead Generation Mastery',
          'description': 'Generate the highest quality leads for the company',
          'status': 'upcoming',
          'type': 'marketing',
          'startDate': Timestamp.fromDate(now.add(const Duration(days: 5))),
          'endDate': Timestamp.fromDate(now.add(const Duration(days: 35))),
          'participants': [],
          'prize': 'AirPods Pro',
          'rules': [
            'Minimum 50 qualified leads',
            'All leads must be verified',
            'Follow company lead scoring criteria',
          ],
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
        {
          'title': 'Team Collaboration Challenge',
          'description': 'Work together to achieve team goals and improve collaboration',
          'status': 'completed',
          'type': 'teamwork',
          'startDate': Timestamp.fromDate(now.subtract(const Duration(days: 30))),
          'endDate': Timestamp.fromDate(now.subtract(const Duration(days: 1))),
          'participants': ['user_1', 'user_2', 'user_3', 'user_4'],
          'prize': 'Team Lunch Voucher',
          'rules': [
            'Complete all team projects on time',
            'Maintain positive team dynamics',
            'Achieve 100% participation rate',
          ],
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
      ];

      for (int i = 0; i < events.length; i++) {
        final eventId = 'event_${i + 1}';
        await _firestore.collection('events').doc(eventId).set(events[i]);
        Logger.info('Created event: $eventId', 'FIRESTORE');
      }
      
      Logger.info('✅ Events seeded successfully', 'FIRESTORE');
    } catch (e) {
      Logger.error('❌ Failed to seed events: $e', 'FIRESTORE');
      rethrow;
    }
  }

  /// Seeds sample teams
  static Future<void> _seedTeams() async {
    try {
      Logger.info('Seeding teams...', 'FIRESTORE');
      
      final teams = [
        {
          'name': 'Sales Champions',
          'description': 'Top-performing sales team with consistent results',
          'imageUrl': null,
          'members': ['user_1', 'user_2'],
          'totalScore': 2500.0,
          'challengesWon': 8,
          'challengesParticipated': 12,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          'stats': {
            'winRate': 0.67,
            'avgScore': 208.33,
            'totalRevenue': 150000.0,
            'customerSatisfaction': 4.8,
          },
        },
        {
          'name': 'Customer Success Heroes',
          'description': 'Dedicated to ensuring customer satisfaction and retention',
          'imageUrl': null,
          'members': ['user_3', 'user_4'],
          'totalScore': 1800.0,
          'challengesWon': 5,
          'challengesParticipated': 10,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          'stats': {
            'winRate': 0.5,
            'avgScore': 180.0,
            'customerRetention': 0.95,
            'responseTime': 2.5,
          },
        },
        {
          'name': 'Marketing Mavericks',
          'description': 'Creative marketing team driving brand awareness',
          'imageUrl': null,
          'members': ['user_1', 'user_3'],
          'totalScore': 2200.0,
          'challengesWon': 6,
          'challengesParticipated': 9,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          'stats': {
            'winRate': 0.67,
            'avgScore': 244.44,
            'leadGeneration': 500,
            'conversionRate': 0.12,
          },
        },
        {
          'name': 'Tech Innovators',
          'description': 'Technology-focused team driving digital transformation',
          'imageUrl': null,
          'members': ['user_2', 'user_4'],
          'totalScore': 1900.0,
          'challengesWon': 4,
          'challengesParticipated': 8,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          'stats': {
            'winRate': 0.5,
            'avgScore': 237.5,
            'projectsCompleted': 15,
            'codeQuality': 4.9,
          },
        },
      ];

      for (int i = 0; i < teams.length; i++) {
        final teamId = 'team_${i + 1}';
        await _firestore.collection('teams').doc(teamId).set(teams[i]);
        Logger.info('Created team: $teamId', 'FIRESTORE');
        
        // Add some followers for each team
        await _seedTeamFollowers(teamId);
      }
      
      Logger.info('✅ Teams seeded successfully', 'FIRESTORE');
    } catch (e) {
      Logger.error('❌ Failed to seed teams: $e', 'FIRESTORE');
      rethrow;
    }
  }

  /// Seeds team followers
  static Future<void> _seedTeamFollowers(String teamId) async {
    try {
      // Add random followers for each team
      final followers = ['user_1', 'user_2', 'user_3', 'user_4'];
      final numFollowers = (followers.length * 0.6).round(); // 60% of users follow each team
      
      for (int i = 0; i < numFollowers; i++) {
        final followerId = followers[i];
        await _firestore
            .collection('teams')
            .doc(teamId)
            .collection('followers')
            .doc(followerId)
            .set({
          'userId': followerId,
          'followedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      Logger.error('❌ Failed to seed team followers: $e', 'FIRESTORE');
    }
  }

  /// Seeds sample streams
  static Future<void> _seedStreams() async {
    try {
      Logger.info('Seeding streams...', 'FIRESTORE');
      
      final now = DateTime.now();
      final streams = [
        {
          'title': 'Live Sales Training Session',
          'description': 'Join us for an interactive sales training session',
          'streamUrl': 'https://stream.example.com/live/sales-training',
          'thumbnailUrl': null,
          'streamerId': 'user_1',
          'streamerName': 'John Doe',
          'streamerAvatar': null,
          'teamId': 'team_1',
          'eventId': 'event_1',
          'status': 'live',
          'startTime': Timestamp.fromDate(now.subtract(const Duration(minutes: 30))),
          'endTime': null,
          'viewerCount': 25,
          'tags': ['sales', 'training', 'live'],
          'metadata': {
            'category': 'education',
            'difficulty': 'beginner',
            'duration': 60,
          },
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
        {
          'title': 'Customer Success Best Practices',
          'description': 'Learn the latest customer success strategies',
          'streamUrl': 'https://stream.example.com/live/customer-success',
          'thumbnailUrl': null,
          'streamerId': 'user_3',
          'streamerName': 'Mike Wilson',
          'streamerAvatar': null,
          'teamId': 'team_2',
          'eventId': 'event_2',
          'status': 'live',
          'startTime': Timestamp.fromDate(now.subtract(const Duration(minutes: 15))),
          'endTime': null,
          'viewerCount': 18,
          'tags': ['customer-success', 'best-practices'],
          'metadata': {
            'category': 'education',
            'difficulty': 'intermediate',
            'duration': 45,
          },
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
        {
          'title': 'Marketing Trends 2024',
          'description': 'Discussion about upcoming marketing trends',
          'streamUrl': 'https://stream.example.com/live/marketing-trends',
          'thumbnailUrl': null,
          'streamerId': 'user_2',
          'streamerName': 'Jane Smith',
          'streamerAvatar': null,
          'teamId': 'team_3',
          'eventId': 'event_3',
          'status': 'ended',
          'startTime': Timestamp.fromDate(now.subtract(const Duration(hours: 2))),
          'endTime': Timestamp.fromDate(now.subtract(const Duration(hours: 1))),
          'viewerCount': 0,
          'tags': ['marketing', 'trends', '2024'],
          'metadata': {
            'category': 'discussion',
            'difficulty': 'advanced',
            'duration': 60,
          },
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        },
      ];

      for (int i = 0; i < streams.length; i++) {
        final streamId = 'stream_${i + 1}';
        await _firestore.collection('streams').doc(streamId).set(streams[i]);
        Logger.info('Created stream: $streamId', 'FIRESTORE');
        
        // Initialize viewer count
        await _firestore
            .collection('streams')
            .doc(streamId)
            .collection('viewers')
            .doc('count')
            .set({'count': streams[i]['viewerCount']});
        
        // Add some chat messages for live streams
        if (streams[i]['status'] == 'live') {
          await _seedStreamChat(streamId);
        }
      }
      
      Logger.info('✅ Streams seeded successfully', 'FIRESTORE');
    } catch (e) {
      Logger.error('❌ Failed to seed streams: $e', 'FIRESTORE');
      rethrow;
    }
  }

  /// Seeds sample chat messages for streams
  static Future<void> _seedStreamChat(String streamId) async {
    try {
      final messages = [
        {
          'streamId': streamId,
          'userId': 'user_1',
          'userName': 'John Doe',
          'userAvatar': null,
          'message': 'Great presentation so far!',
          'timestamp': FieldValue.serverTimestamp(),
          'type': 'text',
        },
        {
          'streamId': streamId,
          'userId': 'user_2',
          'userName': 'Jane Smith',
          'userAvatar': null,
          'message': 'Can you explain more about the ROI calculation?',
          'timestamp': FieldValue.serverTimestamp(),
          'type': 'text',
        },
        {
          'streamId': streamId,
          'userId': 'user_3',
          'userName': 'Mike Wilson',
          'userAvatar': null,
          'message': 'This is very helpful, thank you!',
          'timestamp': FieldValue.serverTimestamp(),
          'type': 'text',
        },
      ];

      for (final message in messages) {
        await _firestore
            .collection('streams')
            .doc(streamId)
            .collection('chat')
            .add(message);
      }
      
      Logger.info('Created chat messages for stream: $streamId', 'FIRESTORE');
    } catch (e) {
      Logger.error('❌ Failed to seed stream chat: $e', 'FIRESTORE');
    }
  }

  /// Clears all seeded data (use with caution!)
  static Future<void> clearAllData() async {
    try {
      Logger.warning('Clearing all Firestore data...', 'FIRESTORE');
      
      final collections = ['users', 'events', 'teams', 'streams'];
      
      for (final collection in collections) {
        final snapshot = await _firestore.collection(collection).get();
        final batch = _firestore.batch();
        
        for (final doc in snapshot.docs) {
          batch.delete(doc.reference);
        }
        
        await batch.commit();
        Logger.info('Cleared collection: $collection', 'FIRESTORE');
      }
      
      Logger.info('✅ All data cleared successfully', 'FIRESTORE');
    } catch (e) {
      Logger.error('❌ Failed to clear data: $e', 'FIRESTORE');
      rethrow;
    }
  }

  /// Checks if data already exists
  static Future<bool> hasData() async {
    try {
      final usersSnapshot = await _firestore.collection('users').limit(1).get();
      return usersSnapshot.docs.isNotEmpty;
    } catch (e) {
      Logger.error('❌ Failed to check data existence: $e', 'FIRESTORE');
      return false;
    }
  }
}
