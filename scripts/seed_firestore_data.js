// Firebase CLI script to seed Firestore data
// Run with: firebase firestore:seed scripts/seed_firestore_data.js

const admin = require('firebase-admin');

// Initialize Firebase Admin SDK
admin.initializeApp();

const db = admin.firestore();

async function seedData() {
  console.log('🌱 Starting Firestore data seeding...');

  try {
    // Seed Users
    console.log('👥 Seeding users...');
    const users = [
      {
        email: 'john.doe@example.com',
        displayName: 'John Doe',
        photoUrl: null,
        isEmailVerified: true,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        preferences: {
          notifications: true,
          theme: 'light',
          language: 'en',
        },
      },
      {
        email: 'jane.smith@example.com',
        displayName: 'Jane Smith',
        photoUrl: null,
        isEmailVerified: true,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        preferences: {
          notifications: false,
          theme: 'dark',
          language: 'en',
        },
      },
      {
        email: 'mike.wilson@example.com',
        displayName: 'Mike Wilson',
        photoUrl: null,
        isEmailVerified: true,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        preferences: {
          notifications: true,
          theme: 'light',
          language: 'en',
        },
      },
      {
        email: 'sarah.johnson@example.com',
        displayName: 'Sarah Johnson',
        photoUrl: null,
        isEmailVerified: false,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        preferences: {
          notifications: true,
          theme: 'light',
          language: 'en',
        },
      },
    ];

    for (let i = 0; i < users.length; i++) {
      const userId = `user_${i + 1}`;
      await db.collection('users').doc(userId).set(users[i]);
      console.log(`✅ Created user: ${userId}`);
    }

    // Seed Events
    console.log('📅 Seeding events...');
    const now = new Date();
    const events = [
      {
        title: 'Q1 Sales Challenge 2024',
        description: 'Compete in our quarterly sales challenge and win amazing prizes!',
        status: 'ongoing',
        type: 'sales',
        startDate: admin.firestore.Timestamp.fromDate(new Date(now.getTime() - 5 * 24 * 60 * 60 * 1000)),
        endDate: admin.firestore.Timestamp.fromDate(new Date(now.getTime() + 25 * 24 * 60 * 60 * 1000)),
        participants: ['user_1', 'user_2', 'user_3'],
        prize: 'MacBook Pro 16"',
        rules: [
          'Minimum 10 sales required',
          'All sales must be documented',
          'No fake leads allowed',
        ],
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      {
        title: 'Customer Satisfaction Excellence',
        description: 'Focus on delivering exceptional customer experiences',
        status: 'ongoing',
        type: 'customer_service',
        startDate: admin.firestore.Timestamp.fromDate(new Date(now.getTime() - 10 * 24 * 60 * 60 * 1000)),
        endDate: admin.firestore.Timestamp.fromDate(new Date(now.getTime() + 20 * 24 * 60 * 60 * 1000)),
        participants: ['user_2', 'user_4'],
        prize: 'iPad Pro',
        rules: [
          'Maintain 95%+ satisfaction rating',
          'Complete all follow-ups within 24 hours',
          'Document all customer interactions',
        ],
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      {
        title: 'Lead Generation Mastery',
        description: 'Generate the highest quality leads for the company',
        status: 'upcoming',
        type: 'marketing',
        startDate: admin.firestore.Timestamp.fromDate(new Date(now.getTime() + 5 * 24 * 60 * 60 * 1000)),
        endDate: admin.firestore.Timestamp.fromDate(new Date(now.getTime() + 35 * 24 * 60 * 60 * 1000)),
        participants: [],
        prize: 'AirPods Pro',
        rules: [
          'Minimum 50 qualified leads',
          'All leads must be verified',
          'Follow company lead scoring criteria',
        ],
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      {
        title: 'Team Collaboration Challenge',
        description: 'Work together to achieve team goals and improve collaboration',
        status: 'completed',
        type: 'teamwork',
        startDate: admin.firestore.Timestamp.fromDate(new Date(now.getTime() - 30 * 24 * 60 * 60 * 1000)),
        endDate: admin.firestore.Timestamp.fromDate(new Date(now.getTime() - 1 * 24 * 60 * 60 * 1000)),
        participants: ['user_1', 'user_2', 'user_3', 'user_4'],
        prize: 'Team Lunch Voucher',
        rules: [
          'Complete all team projects on time',
          'Maintain positive team dynamics',
          'Achieve 100% participation rate',
        ],
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
    ];

    for (let i = 0; i < events.length; i++) {
      const eventId = `event_${i + 1}`;
      await db.collection('events').doc(eventId).set(events[i]);
      console.log(`✅ Created event: ${eventId}`);
    }

    // Seed Teams
    console.log('👥 Seeding teams...');
    const teams = [
      {
        name: 'Sales Champions',
        description: 'Top-performing sales team with consistent results',
        imageUrl: null,
        members: ['user_1', 'user_2'],
        totalScore: 2500.0,
        challengesWon: 8,
        challengesParticipated: 12,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        stats: {
          winRate: 0.67,
          avgScore: 208.33,
          totalRevenue: 150000.0,
          customerSatisfaction: 4.8,
        },
      },
      {
        name: 'Customer Success Heroes',
        description: 'Dedicated to ensuring customer satisfaction and retention',
        imageUrl: null,
        members: ['user_3', 'user_4'],
        totalScore: 1800.0,
        challengesWon: 5,
        challengesParticipated: 10,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        stats: {
          winRate: 0.5,
          avgScore: 180.0,
          customerRetention: 0.95,
          responseTime: 2.5,
        },
      },
      {
        name: 'Marketing Mavericks',
        description: 'Creative marketing team driving brand awareness',
        imageUrl: null,
        members: ['user_1', 'user_3'],
        totalScore: 2200.0,
        challengesWon: 6,
        challengesParticipated: 9,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        stats: {
          winRate: 0.67,
          avgScore: 244.44,
          leadGeneration: 500,
          conversionRate: 0.12,
        },
      },
      {
        name: 'Tech Innovators',
        description: 'Technology-focused team driving digital transformation',
        imageUrl: null,
        members: ['user_2', 'user_4'],
        totalScore: 1900.0,
        challengesWon: 4,
        challengesParticipated: 8,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        stats: {
          winRate: 0.5,
          avgScore: 237.5,
          projectsCompleted: 15,
          codeQuality: 4.9,
        },
      },
    ];

    for (let i = 0; i < teams.length; i++) {
      const teamId = `team_${i + 1}`;
      await db.collection('teams').doc(teamId).set(teams[i]);
      console.log(`✅ Created team: ${teamId}`);

      // Add followers for each team
      const followers = ['user_1', 'user_2', 'user_3', 'user_4'];
      const numFollowers = Math.floor(followers.length * 0.6);

      for (let j = 0; j < numFollowers; j++) {
        const followerId = followers[j];
        await db
          .collection('teams')
          .doc(teamId)
          .collection('followers')
          .doc(followerId)
          .set({
            userId: followerId,
            followedAt: admin.firestore.FieldValue.serverTimestamp(),
          });
      }
    }

    // Seed Streams
    console.log('📺 Seeding streams...');
    const streams = [
      {
        title: 'Live Sales Training Session',
        description: 'Join us for an interactive sales training session',
        streamUrl: 'https://stream.example.com/live/sales-training',
        thumbnailUrl: null,
        streamerId: 'user_1',
        streamerName: 'John Doe',
        streamerAvatar: null,
        teamId: 'team_1',
        eventId: 'event_1',
        status: 'live',
        startTime: admin.firestore.Timestamp.fromDate(new Date(now.getTime() - 30 * 60 * 1000)),
        endTime: null,
        viewerCount: 25,
        tags: ['sales', 'training', 'live'],
        metadata: {
          category: 'education',
          difficulty: 'beginner',
          duration: 60,
        },
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      {
        title: 'Customer Success Best Practices',
        description: 'Learn the latest customer success strategies',
        streamUrl: 'https://stream.example.com/live/customer-success',
        thumbnailUrl: null,
        streamerId: 'user_3',
        streamerName: 'Mike Wilson',
        streamerAvatar: null,
        teamId: 'team_2',
        eventId: 'event_2',
        status: 'live',
        startTime: admin.firestore.Timestamp.fromDate(new Date(now.getTime() - 15 * 60 * 1000)),
        endTime: null,
        viewerCount: 18,
        tags: ['customer-success', 'best-practices'],
        metadata: {
          category: 'education',
          difficulty: 'intermediate',
          duration: 45,
        },
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      {
        title: 'Marketing Trends 2024',
        description: 'Discussion about upcoming marketing trends',
        streamUrl: 'https://stream.example.com/live/marketing-trends',
        thumbnailUrl: null,
        streamerId: 'user_2',
        streamerName: 'Jane Smith',
        streamerAvatar: null,
        teamId: 'team_3',
        eventId: 'event_3',
        status: 'ended',
        startTime: admin.firestore.Timestamp.fromDate(new Date(now.getTime() - 2 * 60 * 60 * 1000)),
        endTime: admin.firestore.Timestamp.fromDate(new Date(now.getTime() - 1 * 60 * 60 * 1000)),
        viewerCount: 0,
        tags: ['marketing', 'trends', '2024'],
        metadata: {
          category: 'discussion',
          difficulty: 'advanced',
          duration: 60,
        },
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
    ];

    for (let i = 0; i < streams.length; i++) {
      const streamId = `stream_${i + 1}`;
      await db.collection('streams').doc(streamId).set(streams[i]);
      console.log(`✅ Created stream: ${streamId}`);

      // Initialize viewer count
      await db
        .collection('streams')
        .doc(streamId)
        .collection('viewers')
        .doc('count')
        .set({ count: streams[i].viewerCount });

      // Add chat messages for live streams
      if (streams[i].status === 'live') {
        const messages = [
          {
            streamId: streamId,
            userId: 'user_1',
            userName: 'John Doe',
            userAvatar: null,
            message: 'Great presentation so far!',
            timestamp: admin.firestore.FieldValue.serverTimestamp(),
            type: 'text',
          },
          {
            streamId: streamId,
            userId: 'user_2',
            userName: 'Jane Smith',
            userAvatar: null,
            message: 'Can you explain more about the ROI calculation?',
            timestamp: admin.firestore.FieldValue.serverTimestamp(),
            type: 'text',
          },
          {
            streamId: streamId,
            userId: 'user_3',
            userName: 'Mike Wilson',
            userAvatar: null,
            message: 'This is very helpful, thank you!',
            timestamp: admin.firestore.FieldValue.serverTimestamp(),
            type: 'text',
          },
        ];

        for (const message of messages) {
          await db
            .collection('streams')
            .doc(streamId)
            .collection('chat')
            .add(message);
        }
        console.log(`✅ Added chat messages for stream: ${streamId}`);
      }
    }

    console.log('🎉 Firestore data seeding completed successfully!');
    console.log('📊 Summary:');
    console.log('  - 4 Users created');
    console.log('  - 4 Events/Challenges created');
    console.log('  - 4 Teams created with followers');
    console.log('  - 3 Streams created with chat messages');
    console.log('  - Team follower relationships established');

  } catch (error) {
    console.error('❌ Error seeding data:', error);
    throw error;
  }
}

// Run the seeding function
seedData()
  .then(() => {
    console.log('✅ Seeding completed successfully');
    process.exit(0);
  })
  .catch((error) => {
    console.error('❌ Seeding failed:', error);
    process.exit(1);
  });
