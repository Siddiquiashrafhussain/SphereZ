class FriendModel {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final int mutualFriends;
  final String status;

  FriendModel({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.mutualFriends,
    this.status = '',
  });
}

class FriendsMockData {
  static final List<FriendModel> suggestions = [
    FriendModel(
      id: 's1',
      name: 'Alex Johnson',
      username: '@alexj',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Alex',
      mutualFriends: 12,
    ),
    FriendModel(
      id: 's2',
      name: 'Sarah Connor',
      username: '@sconnor',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Sarah',
      mutualFriends: 5,
    ),
    FriendModel(
      id: 's3',
      name: 'Michael Smith',
      username: '@mike_s',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Michael',
      mutualFriends: 24,
    ),
    FriendModel(
      id: 's4',
      name: 'Emma Watson',
      username: '@emma_w',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Emma',
      mutualFriends: 8,
    ),
    FriendModel(
      id: 's5',
      name: 'David Brown',
      username: '@dbrown99',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=David',
      mutualFriends: 1,
    ),
  ];

  static final List<FriendModel> yourFriends = [
    FriendModel(
      id: 'f1',
      name: 'Jessica Alba',
      username: '@jess_a',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Jessica',
      mutualFriends: 45,
      status: 'Online',
    ),
    FriendModel(
      id: 'f2',
      name: 'Chris Evans',
      username: '@chrisevans',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Chris',
      mutualFriends: 112,
      status: 'Offline',
    ),
    FriendModel(
      id: 'f3',
      name: 'Robert Downey',
      username: '@ironman',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Robert',
      mutualFriends: 89,
      status: 'In a meeting',
    ),
    FriendModel(
      id: 'f4',
      name: 'Scarlett J.',
      username: '@scarjo',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Scarlett',
      mutualFriends: 76,
      status: 'Online',
    ),
  ];

  static final List<FriendModel> requests = [
    FriendModel(
      id: 'r1',
      name: 'Tom Hanks',
      username: '@tomh',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Tom',
      mutualFriends: 3,
    ),
    FriendModel(
      id: 'r2',
      name: 'Leonardo D.',
      username: '@leodicap',
      avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Leo',
      mutualFriends: 15,
    ),
  ];
}
