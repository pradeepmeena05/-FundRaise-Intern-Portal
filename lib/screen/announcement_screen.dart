import 'package:flutter/material.dart';
import 'package:internportal/core/ui_helper.dart';

class AnnouncementScreen extends StatelessWidget {
  const AnnouncementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8E7FE),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
          child: Center(
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UiHelper.customText(
                      text: "📢 Announcement",
                      fontSize: 24,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF34385A),
                    ),
                    const SizedBox(height: 20),

                    UiHelper.customText(
                      text: "🎉 New Reward Tier Added",
                      fontSize: 18,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 10),

                    UiHelper.customText(
                      text: "Now get a Hoodie at 10,000 points.",
                      fontSize: 16,
                      fontFamily: 'Poppins-light',
                    ),
                    UiHelper.customText(
                      text: "Redeem your Hoodie till:",
                      fontSize: 16,
                      fontFamily: 'Poppins-light',
                    ),
                    const SizedBox(height: 5),
                    UiHelper.customText(
                      text: "🗓 1 Aug 2025",
                      fontSize: 16,
                      fontFamily: 'Poppins-light',
                      color: Colors.redAccent,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
