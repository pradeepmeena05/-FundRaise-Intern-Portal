# 🎯 FundRaise Intern Portal

A modern and clean **Flutter UI** app for interns to track fundraising activities. It includes login/signup, donation stats, leaderboard, and announcements — all using **mock data**, with animations and responsive layout.

---

## 📱 App Screens

### 🔐 Login Page
- UI-only (no real authentication)
- Google Fonts, clean layout

### 🏠 Dashboard Page
- Displays Intern’s Name & Referral Code
- Donation stats (e.g. ₹5,000)
- Unlockable Rewards shown in cards/icons

### 🏆 Leaderboard Page
- Top 5 interns (dummy data)
- Rank medals and animated list entries

### 📢 Announcements Page
- Static/dummy messages (e.g. “New reward added”)

---

## 📸 Screenshots

| Login |Sign up| Dashboard |
|-------|-----------|
| ![Login](screenshots/login.png) |![Login](screenshots/signup.png)| ![Dashboard](screenshots/dashboard.png) |

| Leaderboard | Announcements |
|-------------|---------------|
| ![Leaderboard](screenshots/leaderboard.png) | ![Announcements](screenshots/announcement.png) |


---

## 🎬 Demo Video

[![Watch Demo](https://img.youtube.com/vi/YOUTUBE_VIDEO_ID/0.jpg)](https://youtube.com/shorts/CKX2dbiSmgA?feature=share)


---

## ✨ Features

- Page transition animations (`page_transition`)
- Animated list items in `ListView.builder`
- Mock data only (no backend required)
- Reusable widget components
- Responsive design using `MediaQuery`
- Google Fonts + Lottie animations (optional)

---

## 🚀 Getting Started

### Clone and Run

```bash
git clone https://github.com/your-username/fundraise-intern-portal.git
cd fundraise-intern-portal
flutter pub get
flutter run
