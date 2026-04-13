# 🍽️ Somaiya Canteen App

A production-ready Flutter canteen ordering app for Somaiya Vidyavihar University with a Supabase backend, real-time order tracking, QR token system, and a full admin panel.

---

## 📱 Features

### Student Side
- **Auth** – Register/login with college email
- **Menu** – Browse by category with search
- **Cart** – Add/remove items with quantity controls
- **Checkout** – Pay and place order
- **Token** – Digital order token with QR code shown on phone screen
- **Real-time** – Token screen updates live when status changes
- **Cancel** – Student can cancel order and trigger refund
- **Order History** – View all past orders

### Admin Side
- **PIN-protected** access (no separate login needed)
- **Live Orders Dashboard** – See all active orders in real time
- **Order Management** – Mark as Preparing → Ready → Completed or Cancel
- **Menu Management** – Add, edit, toggle availability, delete items
- **Stats** – Today's revenue, order counts

---

## 🛠️ Setup Guide

### 1. Create Supabase Project

1. Go to [supabase.com](https://supabase.com) → New Project
2. Note down your **Project URL** and **anon/public key** from:
   - Settings → API

### 2. Run Database Schema

1. Go to **SQL Editor** in Supabase Dashboard
2. Paste and run the contents of `supabase_schema.sql`
3. This creates:
   - `profiles` table (user info)
   - `menu_items` table (canteen items)
   - `orders` table (order records)
   - Sample menu data (26 items across 5 categories)

### 3. Enable Realtime

1. In Supabase Dashboard → **Database → Replication**
2. Find the `orders` table
3. Toggle ON: **INSERT**, **UPDATE**, **DELETE**

This enables the live token status updates on the student's phone.

### 4. Configure Supabase Credentials

Edit `lib/core/config/supabase_config.dart`:

```dart
class SupabaseConfig {
  static const String url = 'https://YOUR_PROJECT.supabase.co';
  static const String anonKey = 'YOUR_ANON_KEY_HERE';
}
```

### 5. Install Flutter Dependencies

```bash
cd canteen_app
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### 6. Change Admin PIN (Important!)

Edit `lib/features/admin/providers/admin_provider.dart`:

```dart
const String _adminPin = '1234'; // Change this!
```

Use a 4-digit PIN that only canteen staff know.

### 7. Run the App

```bash
flutter run
```

---

## 📁 Project Structure

```
lib/
├── core/
│   ├── config/          # Supabase config
│   ├── router/          # go_router navigation
│   ├── theme/           # App colors & theme
│   └── widgets/         # Shared widgets (MainScaffold)
├── features/
│   ├── auth/            # Login, Register, auth provider
│   ├── home/            # Home page, MenuItemCard widget
│   ├── menu/            # Menu page, MenuItem model, provider
│   ├── cart/            # Cart page, CartItem model, provider
│   ├── orders/          # Orders page, Token page, Order model, provider
│   ├── profile/         # Profile page
│   └── admin/           # Admin login, dashboard, orders, menu mgmt
└── main.dart
```

---

## 🔐 Admin Access

There are **two ways** to access the admin panel:

1. **From Login page** – Tap "Admin Access →" at the bottom
2. **From Profile page** – Tap "Admin Panel" → enter PIN

Default PIN: `1234` ← **Change before going live!**

---

## 💳 Payment Integration (Razorpay)

The app is structured to integrate Razorpay easily. In `cart_page.dart`, the `_checkout()` method:

```dart
// Current: Direct order placement (for testing)
final orderId = await ref.read(orderRepositoryProvider.notifier).placeOrder(...);

// Production: Integrate Razorpay before placing order:
// 1. Create Razorpay order on your backend
// 2. Open Razorpay checkout
// 3. On success, call placeOrder() with paymentId
// 4. On failure, show error
```

Razorpay Flutter package is already in `pubspec.yaml`.

---

## 📦 Key Packages Used

| Package | Purpose |
|---|---|
| `supabase_flutter` | Backend (auth, database, realtime) |
| `flutter_riverpod` | State management |
| `go_router` | Navigation/routing |
| `qr_flutter` | QR code generation on token |
| `flutter_animate` | Smooth animations |
| `google_fonts` | Typography (Poppins) |
| `cached_network_image` | Food item images |
| `shared_preferences` | Admin PIN session |
| `razorpay_flutter` | Payment gateway (ready to integrate) |

---

## 🎨 Design

The app follows Somaiya's design language:
- **Primary**: Deep navy `#0A1628`
- **Accent**: Vibrant orange `#FF6B00`
- **Typography**: Poppins (matching modern university app style)
- Dark theme throughout

---

## 🗄️ Database Structure

### `menu_items`
| Column | Type | Description |
|---|---|---|
| id | uuid | Primary key |
| name | text | Item name |
| description | text | Short description |
| price | numeric | Price in ₹ |
| category | text | Breakfast/Lunch/Snacks/Beverages/Combos |
| image_url | text | Optional image URL |
| is_veg | boolean | Veg indicator |
| is_available | boolean | Toggle visibility to students |
| prep_time_minutes | int | Estimated prep time |

### `orders`
| Column | Type | Description |
|---|---|---|
| id | uuid | Primary key |
| token_number | text | Display token (e.g. `#14352891`) |
| user_id | uuid | References auth.users |
| items | jsonb | Array of ordered items with qty, price |
| total_amount | numeric | Total paid |
| status | text | pending/preparing/ready/completed/cancelled/refunded |
| payment_method | text | upi/cash/card |

---

## 🚀 Deployment Checklist

- [ ] Change Supabase credentials in `supabase_config.dart`
- [ ] Run `supabase_schema.sql` in your project
- [ ] Enable Realtime for `orders` table
- [ ] Change admin PIN from `1234`
- [ ] Add your Razorpay key for production payments
- [ ] Update app name/bundle ID for Play Store / App Store
- [ ] Add custom logo in `assets/images/`

---

## 📝 Notes

- Students must register with their college email
- Admin PIN is stored locally (no server auth required for admin)
- Refunds are tracked in the database but actual money refund must be done via Razorpay Dashboard
- Orders use Supabase Realtime so the token page updates live — no polling needed
