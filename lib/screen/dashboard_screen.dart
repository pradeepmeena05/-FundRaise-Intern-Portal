import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:internportal/core/ui_helper.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  final List<Map<String, String>> content = [
    {
      "image": "assets/images/boy.png",
      "title": "Track Your Growth",
      "subtitle": "Level up your skills and earn points for each task.",
    },
    {
      "image": "assets/images/gamer.png",
      "title": "Earn Rewards",
      "subtitle": "Top performers win cool perks and certifications.",
    },
    {
      "image": "assets/images/boy2.png",
      "title": "Join the Leaderboard",
      "subtitle": "Compete with others and showcase your talent.",
    },
  ];
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<Offset>(
      begin: const Offset(-1.0, 0),
      end: const Offset(1.0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8E7FE),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 SizedBox(height: 30,),
                SlideTransition(
                  position: _animation,
                  child: UiHelper.customText(
                    text: "Welcome,Pradeep 🤗",
                    fontSize: 25,
                    fontFamily: 'Poppins',
                    color: Color(0xFF34385A),
                  ),
                ),
            
                SizedBox(height: 30),
            
                Card(
                  color: Colors.white,
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UiHelper.customText(
                          text: "Referral Code",
                          fontSize: 14,
                          fontFamily: 'Poppins-regular',
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            UiHelper.customText(
                              text: "pradeep2025",
                              fontSize: 16,
                              fontFamily: 'Poppins',
                            ),
                            FloatingActionButton.small(
                              onPressed: () {
                                Clipboard.setData(
                                  ClipboardData(text: 'pradeep2025'),
                                );
                              },
                              child: Icon(Icons.copy, size: 18),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            
                SizedBox(height: 20),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: 100,
                    minWidth: double.infinity,
                  ),
                  child: Card(
                    color: Colors.white,
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UiHelper.customText(
                            text: "Total Donations Raised",
                            fontSize: 14,
                            fontFamily: 'Poppins-regular',
                          ),
                          SizedBox(height: 10),
                          UiHelper.customText(
                            text: "₹ 50000",
                            fontSize: 18,
                            fontFamily: 'Poppins',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              
                  SizedBox(height: 30,),
               SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(8),
                itemCount: content.length,
                itemBuilder: (context, index) {
                  final item = content[index];
                  return ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: 160,
              maxWidth: 200,
            ),
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(item['image']!, height: 60),
                    const SizedBox(height: 10),
                    Text(
                      item['title']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item['subtitle']!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
                  );
                },
              ),
            ),
            
              ],
            ),
          ),
        ),
      ),
    );
  }
}
