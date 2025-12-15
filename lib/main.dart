// 

// --- NEW MODERN UI VERSION (same functions, new design) ---
import 'package:flutter/material.dart';

void main() {
  runApp(const ModernClassroomApp());
}

class ModernClassroomApp extends StatelessWidget {
  const ModernClassroomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern Classroom',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xfff4f5ff),
      ),
      home: ModernHome(),
    );
  }
}

class ModernHome extends StatefulWidget {
  @override
  _ModernHomeState createState() => _ModernHomeState();
}

class _ModernHomeState extends State<ModernHome>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0;
  int selectedImageIndex = 0;

  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _fade;

  final List<Map<String, dynamic>> lessons = [
    {
      "title": "Bài tập 1: bài viết địa danh",
      "description": "",
      "color": Colors.blue.shade50,
      "iconColor": Colors.blue,
      "images": ["assets/images/bt1.png"],
    },
    {
      "title": "Bài tập 2: Giao diện Lớp học",
      "description": "",
      "color": Colors.purple.shade50,
      "iconColor": Colors.purple,
      "images": ["assets/images/bt2.png"],
    },
    {
      "title": "Bài tập 3: Giao diện DS địa điểm phức tạp",
      "description": "",
      "color": Colors.deepPurple.shade50,
      "iconColor": Colors.deepPurple,
      "images": [
        "assets/images/bt3(1).png",
        "assets/images/bt3(2).png"
      ],
    },
    {
      "title": "Bài tập 4: Đổi màu nền(Statefull widget)",
      "description": "",
      "color": Colors.indigo.shade50,
      "iconColor": Colors.indigo,
      "images": [
        "assets/images/bt4(1).png",
        "assets/images/bt4(2).png",
        "assets/images/bt4(3).png",
      ],
    },
    {
      "title": "Bài tập 5: Login and Register",
      "description": "",
      "color": Colors.teal.shade50,
      "iconColor": Colors.teal,
      "images": [
        "assets/images/bt5(1).png",
        "assets/images/bt5(2).png",
      ],
    },
    {
      "title": "Bài tập 6: shop thời trang",
      "description": "",
      "color": Colors.cyan.shade50,
      "iconColor": Colors.cyan,
      "images": [
        "assets/images/bt6(1).png",
        "assets/images/bt6(2).png",
      ],
    },
    {
      "title": "Bài tập 7: Chi tiết sản phẩm",
      "description": "",
      "color": Colors.blueGrey.shade50,
      "iconColor": Colors.blueGrey,
      "images": [
        "assets/images/bt7(1).png",
        "assets/images/bt7(2).png",
      ],
    },
    {
      "title": "Bài tập 8: Login and Profile",
      "description": "",
      "color": Colors.pink.shade50,
      "iconColor": Colors.pink,
      "images": [
        "assets/images/bt8(1).png",
        "assets/images/bt8(2).png",
      ],
    }
  ];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 400));

    _scale = Tween<double>(begin: 0.96, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changeLesson(int index) {
    setState(() {
      selectedIndex = index;
      selectedImageIndex = 0;
      _controller.reset();
      _controller.forward();
    });
    Navigator.pop(context);
  }

  void _nextImage() {
    if (selectedImageIndex < lessons[selectedIndex]["images"].length - 1) {
      setState(() {
        selectedImageIndex++;
        _controller.reset();
        _controller.forward();
      });
    }
  }

  void _prevImage() {
    if (selectedImageIndex > 0) {
      setState(() {
        selectedImageIndex--;
        _controller.reset();
        _controller.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = lessons[selectedIndex];
    final images = current["images"] as List<String>;
    final multi = images.length > 1;

    return Scaffold(
      drawer: _buildNewDrawer(),
      appBar: AppBar(
        elevation: 3,
        shadowColor: Colors.deepPurple.withOpacity(0.1),
        backgroundColor: Colors.white,
        title: Text(
          current["title"],
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: Builder(builder: (context) {
          return IconButton(
            icon: const Icon(Icons.menu_rounded, color: Colors.deepPurple),
            onPressed: () => Scaffold.of(context).openDrawer(),
          );
        }),
      ),

      body: FadeTransition(
        opacity: _fade,
        child: ScaleTransition(
          scale: _scale,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // HEADER
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [current["iconColor"], Colors.deepPurpleAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: current["iconColor"].withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.task, size: 32, color: Colors.white),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          current["title"],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepPurple.withOpacity(0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 6),
                        )
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Stack(
                        children: [
                          InteractiveViewer(
                            minScale: 0.5,
                            maxScale: 3.0,
                            child: Image.asset(
                              images[selectedImageIndex],
                              fit: BoxFit.contain,
                            ),
                          ),

                          // PREV BUTTON
                          if (multi && selectedImageIndex > 0)
                            Positioned(
                              left: 10,
                              top: 0,
                              bottom: 0,
                              child: Center(
                                child: _circleBtn(Icons.chevron_left, _prevImage),
                              ),
                            ),

                          // NEXT BUTTON
                          if (multi && selectedImageIndex < images.length - 1)
                            Positioned(
                              right: 10,
                              top: 0,
                              bottom: 0,
                              child: Center(
                                child: _circleBtn(Icons.chevron_right, _nextImage),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),

                if (multi) const SizedBox(height: 16),

                if (multi)
                  SizedBox(
                    height: 80,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: images.length,
                      itemBuilder: (context, i) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedImageIndex = i;
                              _controller.reset();
                              _controller.forward();
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: i == selectedImageIndex
                                    ? current["iconColor"]
                                    : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                images[i],
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 20),

                _progressCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback action) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
          )
        ],
      ),
      child: IconButton(
        onPressed: action,
        icon: Icon(icon, color: Colors.deepPurple),
      ),
    );
  }

  Widget _progressCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Tiến độ hoàn thành",
                  style: TextStyle(fontWeight: FontWeight.w600)),
              Text(
                "${((selectedIndex + 1) / lessons.length * 100).round()}%",
                style: const TextStyle(
                    color: Colors.deepPurple, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: (selectedIndex + 1) / lessons.length,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
            color: Colors.deepPurple,
            backgroundColor: Colors.deepPurple.shade100,
          ),
        ],
      ),
    );
  }

  // NEW DRAWER
  Widget _buildNewDrawer() {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.deepPurple.shade200,
              Colors.blue.shade200,
              Colors.white,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const CircleAvatar(
                radius: 38,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 42, color: Colors.deepPurple),
              ),
              const SizedBox(height: 14),
              const Text(
                "Minh Phước",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "22T1020333@husc.edu.vn",
                style: TextStyle(
                  color: Colors.deepPurple.shade700,
                ),
              ),
              const SizedBox(height: 20),
              const Divider(thickness: 1.2),

              Expanded(
                child: ListView.builder(
                  itemCount: lessons.length,
                  itemBuilder: (ctx, i) {
                    return ListTile(
                      leading: Icon(Icons.book,
                          color: i == selectedIndex
                              ? Colors.deepPurple
                              : Colors.black87),
                      title: Text(lessons[i]["title"]),
                      selected: i == selectedIndex,
                      onTap: () => _changeLesson(i),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
