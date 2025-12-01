import 'package:flutter/material.dart';

void main() {
  runApp(const VideoStreamApp());
}

class VideoStreamApp extends StatelessWidget {
  const VideoStreamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StreamNest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.red,
      ),
      home: const LoginPage(),
    );
  }
}

/// ---------------------- LOGIN PAGE ----------------------
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscure = true;
  bool _isLoading = false;

  void _fakeLogin() async {
    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;
    setState(() => _isLoading = false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.play_circle_fill,
                size: size.width * 0.25,
              ),
              const SizedBox(height: 12),
              Text(
                'StreamNest',
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Watch, share & explore videos',
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 28),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: _obscure,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscure ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscure = !_obscure;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: _isLoading ? null : _fakeLogin,
                  child: _isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Login'),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'This is a demo UI. Real Firebase Auth can be\nconnected later.',
                style: textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ---------------------- MAIN SHELL WITH BOTTOM NAV ----------------------
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    UploadPage(),
    NotificationsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StreamNest'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: VideoSearchDelegate(sampleVideos),
              );
            },
          ),
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.cloud_upload_outlined),
            selectedIcon: Icon(Icons.cloud_upload),
            label: 'Upload',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_outlined),
            selectedIcon: Icon(Icons.notifications),
            label: 'Alerts',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

/// ---------------------- SAMPLE DATA ----------------------
class VideoItem {
  final String title;
  final String channel;
  final String views;
  final String timeAgo;
  final String thumbnailColorName;
  final IconData icon;

  const VideoItem({
    required this.title,
    required this.channel,
    required this.views,
    required this.timeAgo,
    required this.thumbnailColorName,
    required this.icon,
  });
}

const List<VideoItem> sampleVideos = [
  VideoItem(
    title: 'Flutter Tutorial: Build a Video App UI',
    channel: 'Code with Fatima',
    views: '12K views',
    timeAgo: '2 days ago',
    thumbnailColorName: 'Red',
    icon: Icons.code,
  ),
  VideoItem(
    title: 'Calm Morning Routine for Homeschool Moms',
    channel: 'SmartNest',
    views: '8.3K views',
    timeAgo: '1 week ago',
    thumbnailColorName: 'Blue',
    icon: Icons.coffee,
  ),
  VideoItem(
    title: 'Live Q&A: Ask me anything about Flutter',
    channel: 'DevLive',
    views: '25K views',
    timeAgo: 'Live replay',
    thumbnailColorName: 'Green',
    icon: Icons.live_tv,
  ),
  VideoItem(
    title: 'Top 10 Productivity Apps in 2025',
    channel: 'ProductiveYou',
    views: '90K views',
    timeAgo: '3 weeks ago',
    thumbnailColorName: 'Orange',
    icon: Icons.schedule,
  ),
];

/// ---------------------- HOME PAGE ----------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openVideo(BuildContext context, VideoItem video) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPlayerPage(video: video),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: sampleVideos.length,
      itemBuilder: (context, index) {
        final video = sampleVideos[index];

        return InkWell(
          onTap: () => _openVideo(context, video),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Fake thumbnail
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      colors: [
                        Colors.grey.shade800,
                        Colors.grey.shade600,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      video.icon,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(
                  video.title,
                  maxLines: 2,
                ),
                subtitle: Text(
                  '${video.channel} • ${video.views} • ${video.timeAgo}',
                  maxLines: 1,
                ),
                trailing: const Icon(Icons.more_vert),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// ---------------------- VIDEO PLAYER PAGE ----------------------
class VideoPlayerPage extends StatelessWidget {
  final VideoItem video;

  const VideoPlayerPage({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Now Playing'),
      ),
      body: Column(
        children: [
          // Fake video player
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(
                  Icons.play_circle_fill,
                  size: 72,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  video.title,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${video.views} • ${video.timeAgo}',
                  style: textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _VideoActionButton(
                      icon: Icons.thumb_up_alt_outlined,
                      label: 'Like',
                    ),
                    _VideoActionButton(
                      icon: Icons.comment_outlined,
                      label: 'Comment',
                    ),
                    _VideoActionButton(
                      icon: Icons.share_outlined,
                      label: 'Share',
                    ),
                    _VideoActionButton(
                      icon: Icons.download_outlined,
                      label: 'Save',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                  title: Text(video.channel),
                  subtitle: const Text('123K subscribers'),
                  trailing: FilledButton(
                    onPressed: () {},
                    child: const Text('Subscribe'),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Video description goes here. In a real app, this would show more details '
                  'about the content, links, and hashtags.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                Text(
                  'Comments',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: 5,
              itemBuilder: (context, index) {
                return const ListTile(
                  leading: CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                  title: Text('User123'),
                  subtitle: Text(
                    'Amazing video! This UI-based clone is super helpful.',
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _VideoActionButton({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Icon(icon),
        const SizedBox(height: 4),
        Text(
          label,
          style: textTheme.bodySmall,
        ),
      ],
    );
  }
}

/// ---------------------- UPLOAD PAGE (FAKE UPLOAD UI) ----------------------
class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  bool _isPublic = true;
  bool _isUploading = false;

  void _fakeUpload() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a title')),
      );
      return;
    }

    setState(() => _isUploading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _isUploading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Video uploaded (demo only)!')),
    );

    _titleController.clear();
    _descController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Upload Video',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade400),
              color: Colors.grey.shade100,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.cloud_upload_outlined, size: 48),
                  const SizedBox(height: 8),
                  Text(
                    'Tap to select video (demo)',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Video title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _descController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Description',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Public'),
            subtitle: const Text('If off, video will be private'),
            value: _isPublic,
            onChanged: (v) {
              setState(() {
                _isPublic = v;
              });
            },
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton.icon(
              onPressed: _isUploading ? null : _fakeUpload,
              icon: _isUploading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.cloud_upload),
              label: Text(_isUploading ? 'Uploading...' : 'Upload'),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Note: This is only a front-end demo.\n'
            'Real upload & Firebase Storage can be added later.',
            style: textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

/// ---------------------- NOTIFICATIONS PAGE ----------------------
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> notifications = [
      'New video from SmartNest: "AI Tools for Homeschool"',
      'Your upload "Flutter Video UI" is now live!',
      'DevLive started a live stream: "Flutter Q&A".',
      'New subscriber: @coding_kid',
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(12.0),
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.notifications),
          title: Text(notifications[index]),
          subtitle: const Text('Just now'),
          trailing: const Icon(Icons.chevron_right),
        );
      },
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemCount: notifications.length,
    );
  }
}

/// ---------------------- PROFILE PAGE ----------------------
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 40,
            child: Icon(Icons.person, size: 40),
          ),
          const SizedBox(height: 12),
          Text(
            'Demo User',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '@streamnest_user',
            style: textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              _ProfileStat(label: 'Subscribers', value: '1.2K'),
              _ProfileStat(label: 'Videos', value: '23'),
              _ProfileStat(label: 'Likes', value: '8.4K'),
            ],
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'About',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Welcome to my channel! I share tutorials, calm productivity tips, '
            'and homeschooling content. This profile screen is just a demo UI.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Your Videos',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: sampleVideos.length,
            itemBuilder: (context, index) {
              final video = sampleVideos[index];
              return ListTile(
                leading: Container(
                  width: 80,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey.shade700,
                  ),
                  child: const Icon(Icons.play_arrow, color: Colors.white),
                ),
                title: Text(
                  video.title,
                  maxLines: 1,
                ),
                subtitle: Text('${video.views} • ${video.timeAgo}'),
              );
            },
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Logout clicked (demo only).'),
                  ),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          value,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
        ),
      ],
    );
  }
}

/// ---------------------- SEARCH DELEGATE ----------------------
class VideoSearchDelegate extends SearchDelegate<VideoItem?> {
  final List<VideoItem> videos;

  VideoSearchDelegate(this.videos);

  @override
  String? get searchFieldLabel => 'Search videos';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final result = videos
        .where((v) =>
            v.title.toLowerCase().contains(query.toLowerCase()) ||
            v.channel.toLowerCase().contains(query.toLowerCase()))
        .toList();

    if (result.isEmpty) {
      return const Center(
        child: Text('No videos found.'),
      );
    }

    return ListView.builder(
      itemCount: result.length,
      itemBuilder: (context, index) {
        final video = result[index];
        return ListTile(
          leading: const Icon(Icons.play_circle_fill),
          title: Text(video.title),
          subtitle: Text(video.channel),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => VideoPlayerPage(video: video),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = videos
        .where((v) =>
            v.title.toLowerCase().contains(query.toLowerCase()) ||
            v.channel.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final video = suggestions[index];
        return ListTile(
          leading: const Icon(Icons.play_circle_outline),
          title: Text(video.title),
          subtitle: Text(video.channel),
          onTap: () {
            query = video.title;
            showResults(context);
          },
        );
      },
    );
  }
}
