import 'package:flutter/material.dart';
import 'package:internportal/core/ui_helper.dart';
import 'package:internportal/data/model/leaderboarddata.dart';

class LeaderboardScreen extends StatefulWidget {
  LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final List<LeaderboardData> leaderboardList = [
    LeaderboardData(
      name: 'Pradeep',
      points: 1200,
      avatarUrl: 'assets/images/boy.png',
    ),
    LeaderboardData(
      name: 'Amit',
      points: 980,
      avatarUrl: 'assets/images/boy2.png',
    ),
    LeaderboardData(
      name: 'Sneha',
      points: 860,
      avatarUrl: 'assets/images/gamer.png',
    ),
    LeaderboardData(
      name: 'Riya',
      points: 820,
      avatarUrl: 'assets/images/man.png',
    ),
    LeaderboardData(
      name: 'Karan',
      points: 790,
      avatarUrl: 'assets/images/woman.png',
    ),
    LeaderboardData(
      name: 'Divya',
      points: 750,
      avatarUrl: 'assets/images/woman2.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
            UiHelper.customText(
              text: "LeaderBoard",
              fontSize: 25,
              fontFamily: 'Poppins',
              color: Color(0xFF34385A),
            ),
            
            Expanded(
              child: ListView.builder(
                itemCount: leaderboardList.length,
                itemBuilder: (context, index) {
                  final intervalStart = index * 0.1;
                  final intervalEnd = intervalStart + 0.5;

                  final animation = Tween<Offset>(
                    begin: const Offset(-1.5, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: _controller,
                      curve: Interval(
                        intervalStart.clamp(0.0, 1.0),
                        intervalEnd.clamp(0.0, 1.0),
                        curve: Curves.easeOut,
                      ),
                    ),
                  );

                  return SlideTransition(
                    position: animation,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Card(
                        elevation: 5,
                        color: Colors.white,
                        child: ListTile(
                          leading: Image.asset(
                            leaderboardList[index].avatarUrl,
                          ),
                          title: UiHelper.customText(
                            text: leaderboardList[index].name,
                            fontSize: 16,
                            fontFamily: 'Poppins',
                          ),
                          subtitle: UiHelper.customText(
                            text: leaderboardList[index].points.toString(),
                            fontSize: 14,
                            fontFamily: 'Poppins-light',
                          ),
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
    );
  }
}
