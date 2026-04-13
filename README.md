# Canteen Ordering App

A Flutter-based canteen ordering system designed for a college environment. The app allows users to browse menu items, place orders digitally, and receive a token for pickup. It also includes an admin panel to manage orders and menu items in real time.

---

## Features

### User Side
- Email/password authentication using Supabase
- Browse menu with categories
- View item details including availability
- Add/remove items from cart
- Update item quantities
- Checkout with:
  - Online payment (Razorpay test mode)
  - Cash at counter
- Token generation after successful order
- Real-time order status updates
- Cancel order option (before completion)
- View order history
- Basic profile screen with logout

### Admin Side
- Admin login (PIN or credentials-based)
- Dashboard with order overview
- View active and past orders
- Update order status (Preparing, Ready, Completed, Cancelled)
- Add new menu items
- Edit existing items
- Delete items
- Toggle item availability

---

## Tech Stack

- Flutter
- Riverpod (state management)
- GoRouter (navigation)
- Supabase (authentication, database, realtime)
- Razorpay (test mode payments)

---

## APK

Download the latest APK from:

[https://drive.google.com/file/d/1q4wNBA5rNZ0VwgUue0Uv9Cy8LA4GBXfZ/view?usp=sharing]


---

## Project Structure

The project follows a feature-first architecture:


lib/
core/
config/
router/
theme/
widgets/
features/
auth/
home/
menu/
cart/
orders/
profile/
admin/


Each feature contains its own models, providers, and UI layers.

---

## Setup Instructions

### 1. Clone the repository

```bash
git clone https://github.com/Neel0505/canteen-app.git
cd canteen-app
2. Install dependencies
flutter pub get
3. Configure Supabase

Copy the example config file:

cp lib/core/config/supabase_config.example.dart lib/core/config/supabase_config.dart

Open lib/core/config/supabase_config.dart and add your credentials:

class SupabaseConfig {
  static const String url = 'https://YOUR_PROJECT.supabase.co';
  static const String anonKey = 'YOUR_ANON_KEY';
}
4. Run the app
flutter run
Test Credentials

User:
email: test@test.com

password: 123456

Admin:
email: canteen@admin.com

password: 123456

Notes
Payments are handled in Razorpay test mode (no real transactions)
Supabase is used for authentication, database, and realtime updates
This project is built as a full-stack demonstration of a real-world ordering system