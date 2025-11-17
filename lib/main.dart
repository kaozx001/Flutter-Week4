import 'package:flutter/material.dart';

void main() {
  runApp(const AnimeIGApp());
}

class AnimeIGApp extends StatelessWidget {
  const AnimeIGApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Anime IG',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const AnimeIGHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class AnimeIGHomePage extends StatefulWidget {
  const AnimeIGHomePage({Key? key}) : super(key: key);

  @override
  State<AnimeIGHomePage> createState() => _AnimeIGHomePageState();
}

class _AnimeIGHomePageState extends State<AnimeIGHomePage> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> posts = [
    {
      'username': 'attack_on_titan',
      'userImage': 'https://i.pravatar.cc/150?img=1',
      'postImage': 'https://picsum.photos/800/800?random=1',
      'likes': '2.5M',
      'caption': 'The final season is here! 🔥 #AttackOnTitan #Anime',
      'time': '2 hours ago',
      'isLiked': false,
      'isSaved': false,
    },
    {
      'username': 'demon_slayer_official',
      'userImage': 'https://i.pravatar.cc/150?img=2',
      'postImage': 'https://picsum.photos/800/800?random=2',
      'likes': '3.2M',
      'caption': 'Tanjiro vs Upper Moon! Epic battle! ⚔️ #DemonSlayer',
      'time': '5 hours ago',
      'isLiked': false,
      'isSaved': false,
    },
    {
      'username': 'one_piece_anime',
      'userImage': 'https://i.pravatar.cc/150?img=3',
      'postImage': 'https://picsum.photos/800/800?random=3',
      'likes': '4.1M',
      'caption': 'Gear 5 Luffy! The power of imagination! 🏴‍☠️ #OnePiece',
      'time': '8 hours ago',
      'isLiked': false,
      'isSaved': false,
    },
    {
      'username': 'jujutsu_kaisen',
      'userImage': 'https://i.pravatar.cc/150?img=4',
      'postImage': 'https://picsum.photos/800/800?random=4',
      'likes': '2.8M',
      'caption': 'Gojo Satoru - The strongest! 👁️ #JujutsuKaisen',
      'time': '12 hours ago',
      'isLiked': false,
      'isSaved': false,
    },
    {
      'username': 'my_hero_academia',
      'userImage': 'https://i.pravatar.cc/150?img=5',
      'postImage': 'https://picsum.photos/800/800?random=5',
      'likes': '1.9M',
      'caption': 'Plus Ultra! New episode out now! 💪 #MyHeroAcademia',
      'time': '1 day ago',
      'isLiked': false,
      'isSaved': false,
    },
  ];

  final List<Map<String, String>> stories = [
    {'username': 'Your Story', 'image': 'https://i.pravatar.cc/150?img=10'},
    {'username': 'naruto_uzumaki', 'image': 'https://i.pravatar.cc/150?img=11'},
    {'username': 'goku_official', 'image': 'https://i.pravatar.cc/150?img=12'},
    {'username': 'luffy_pirate', 'image': 'https://i.pravatar.cc/150?img=13'},
    {'username': 'ichigo_bankai', 'image': 'https://i.pravatar.cc/150?img=14'},
    {'username': 'eren_yeager', 'image': 'https://i.pravatar.cc/150?img=15'},
    {'username': 'tanjiro_kamado', 'image': 'https://i.pravatar.cc/150?img=16'},
  ];

  Widget _buildHomePage() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Stories Section
          Container(
            height: 110,
            color: Colors.black,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: stories.length,
              itemBuilder: (context, index) {
                final story = stories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFD1D1D),
                              Color(0xFFF77737),
                              Color(0xFFFCAF45),
                            ],
                          ),
                        ),
                        padding: const EdgeInsets.all(3),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black,
                            border: Border.all(
                              color: Colors.black,
                              width: 3,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 32,
                            backgroundImage: NetworkImage(story['image']!),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        width: 70,
                        child: Text(
                          story['username']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          const Divider(color: Colors.grey, height: 1),

          // Posts Section
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Post Header
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundImage: NetworkImage(post['userImage']),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            post['username'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.more_vert,
                            color: Colors.white,
                          ),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),

                  // Post Image
                  Image.network(
                    post['postImage'],
                    width: double.infinity,
                    height: 400,
                    fit: BoxFit.cover,
                  ),

                  // Action Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            post['isLiked']
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: post['isLiked'] ? Colors.red : Colors.white,
                            size: 28,
                          ),
                          onPressed: () {
                            setState(() {
                              post['isLiked'] = !post['isLiked'];
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.chat_bubble_outline,
                            color: Colors.white,
                            size: 26,
                          ),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.send_outlined,
                            color: Colors.white,
                            size: 26,
                          ),
                          onPressed: () {},
                        ),
                        const Spacer(),
                        IconButton(
                          icon: Icon(
                            post['isSaved']
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                            color: Colors.white,
                            size: 28,
                          ),
                          onPressed: () {
                            setState(() {
                              post['isSaved'] = !post['isSaved'];
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  // Likes Count
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      '${post['likes']} likes',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  // Caption
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: post['username'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          TextSpan(
                            text: ' ${post['caption']}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Time
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      post['time'],
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchPage() {
    return GridView.builder(
      padding: const EdgeInsets.all(2),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: 30,
      itemBuilder: (context, index) {
        return Image.network(
          'https://picsum.photos/400/400?random=${index + 20}',
          fit: BoxFit.cover,
        );
      },
    );
  }

  Widget _buildAddPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.add_photo_alternate_outlined,
            size: 100,
            color: Colors.grey[700],
          ),
          const SizedBox(height: 20),
          Text(
            'Create New Post',
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.photo_library),
            label: const Text('Choose from Gallery'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
          ),
          const SizedBox(height: 15),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt),
            label: const Text('Take Photo'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReelsPage() {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      itemCount: 5,
      itemBuilder: (context, index) {
        return Stack(
          children: [
            // Video Background
            Container(
              color: Colors.grey[900],
              child: Center(
                child: Image.network(
                  'https://picsum.photos/600/1200?random=${index + 50}',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),

            // Gradient Overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
            ),

            // Right Side Actions
            Positioned(
              right: 10,
              bottom: 100,
              child: Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.favorite_border, size: 32),
                    color: Colors.white,
                    onPressed: () {},
                  ),
                  const Text('125K', style: TextStyle(color: Colors.white)),
                  const SizedBox(height: 20),
                  IconButton(
                    icon: const Icon(Icons.comment_outlined, size: 32),
                    color: Colors.white,
                    onPressed: () {},
                  ),
                  const Text('1.2K', style: TextStyle(color: Colors.white)),
                  const SizedBox(height: 20),
                  IconButton(
                    icon: const Icon(Icons.send_outlined, size: 32),
                    color: Colors.white,
                    onPressed: () {},
                  ),
                  const Text('Share', style: TextStyle(color: Colors.white)),
                  const SizedBox(height: 20),
                  IconButton(
                    icon: const Icon(Icons.more_vert, size: 32),
                    color: Colors.white,
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            // Bottom Info
            Positioned(
              left: 16,
              right: 80,
              bottom: 100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/150?img=${index + 20}',
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'anime_reels',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                        child: const Text('Follow'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Amazing anime moment! 🔥 #anime #epic',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProfilePage() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Profile Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                        'https://i.pravatar.cc/150?img=30',
                      ),
                    ),
                    const SizedBox(width: 30),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatColumn('125', 'Posts'),
                          _buildStatColumn('2.5M', 'Followers'),
                          _buildStatColumn('350', 'Following'),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Anime Lover 🎌',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Living in anime world 🌸\nAttack on Titan fan ⚔️\nOne Piece forever! 🏴‍☠️',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[800],
                        ),
                        child: const Text('Edit Profile'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[800],
                        ),
                        child: const Text('Share Profile'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(color: Colors.grey),

          // Posts Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(2),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
            ),
            itemCount: 18,
            itemBuilder: (context, index) {
              return Image.network(
                'https://picsum.photos/400/400?random=${index + 100}',
                fit: BoxFit.cover,
              );
            },
          ),
        ],
      ),
    );
  }

  Column _buildStatColumn(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(
              backgroundColor: Colors.black,
              elevation: 0,
              title: const Text(
                'Anime IG',
                style: TextStyle(
                  fontFamily: 'Cursive',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.send_outlined),
                  onPressed: () {},
                ),
              ],
            )
          : _selectedIndex == 1
              ? AppBar(
                  backgroundColor: Colors.black,
                  elevation: 0,
                  title: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search anime...',
                        hintStyle: TextStyle(color: Colors.grey[600]),
                        prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                )
              : _selectedIndex == 4
                  ? AppBar(
                      backgroundColor: Colors.black,
                      elevation: 0,
                      title: const Text(
                        'anime_lover_2024',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      actions: [
                        IconButton(
                          icon: const Icon(Icons.add_box_outlined),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.menu),
                          onPressed: () {},
                        ),
                      ],
                    )
                  : null,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomePage(),
          _buildSearchPage(),
          _buildAddPage(),
          _buildReelsPage(),
          _buildProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 28),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, size: 28),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined, size: 28),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie_outlined, size: 28),
            label: 'Reels',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, size: 28),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}