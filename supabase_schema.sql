-- ============================================================
-- SOMAIYA CANTEEN APP - SUPABASE DATABASE SCHEMA
-- Run this in your Supabase SQL Editor (supabase.com → SQL Editor)
-- ============================================================

-- 1. PROFILES TABLE (extends Supabase auth.users)
create table if not exists public.profiles (
  id uuid references auth.users(id) on delete cascade primary key,
  full_name text not null,
  roll_number text,
  email text,
  created_at timestamptz default now()
);

-- Enable Row Level Security
alter table public.profiles enable row level security;

-- Policies
create policy "Users can view own profile"
  on public.profiles for select
  using (auth.uid() = id);

create policy "Users can update own profile"
  on public.profiles for update
  using (auth.uid() = id);

create policy "Allow insert during signup"
  on public.profiles for insert
  with check (auth.uid() = id);

-- Auto-create profile on user signup
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, full_name, email)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', 'Student'),
    new.email
  );
  return new;
end;
$$ language plpgsql security definer;

create or replace trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();


-- ============================================================
-- 2. MENU ITEMS TABLE
-- ============================================================
create table if not exists public.menu_items (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text default '',
  price numeric(10,2) not null,
  category text not null default 'Snacks',
  image_url text,
  is_available boolean default true,
  is_veg boolean default true,
  tags text[] default '{}',
  prep_time_minutes int default 10,
  calories int,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- RLS for menu items (public read, admin write)
alter table public.menu_items enable row level security;

create policy "Anyone can read menu items"
  on public.menu_items for select
  to anon, authenticated
  using (true);

create policy "Authenticated users can manage menu"
  on public.menu_items for all
  to authenticated
  using (true)
  with check (true);


-- ============================================================
-- 3. ORDERS TABLE
-- ============================================================
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  token_number text not null,
  user_id uuid references auth.users(id) on delete set null,
  user_name text not null default 'Student',
  items jsonb not null default '[]',
  total_amount numeric(10,2) not null,
  status text not null default 'pending'
    check (status in ('pending','preparing','ready','completed','cancelled','refunded')),
  payment_method text not null default 'upi'
    check (payment_method in ('upi','cash','card')),
  payment_id text,
  cancel_reason text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- RLS for orders
alter table public.orders enable row level security;

create policy "Users can read own orders"
  on public.orders for select
  to authenticated
  using (auth.uid() = user_id);

create policy "Users can insert own orders"
  on public.orders for insert
  to authenticated
  with check (auth.uid() = user_id);

create policy "Users can update own orders (for cancel)"
  on public.orders for update
  to authenticated
  using (auth.uid() = user_id);

-- Admin can see all orders (via service role or special policy)
-- For now, we allow authenticated users to see all orders for admin panel
-- In production, add proper admin role check
create policy "Authenticated can view all orders for admin"
  on public.orders for select
  to authenticated
  using (true);

create policy "Authenticated can update all orders for admin"
  on public.orders for update
  to authenticated
  using (true)
  with check (true);


-- ============================================================
-- 4. SAMPLE MENU DATA (Run after creating tables)
-- ============================================================
insert into public.menu_items (name, description, price, category, is_veg, prep_time_minutes, calories) values
  -- Breakfast
  ('Vada Pav', 'Mumbai''s favourite street food - spiced potato in a bun', 20, 'Breakfast', true, 5, 280),
  ('Poha', 'Flattened rice with peas, mustard seeds and lemon', 30, 'Breakfast', true, 8, 200),
  ('Upma', 'Semolina cooked with vegetables and spices', 35, 'Breakfast', true, 10, 220),
  ('Bread Omelette', 'Two eggs omelette with toasted bread', 45, 'Breakfast', false, 7, 320),
  ('Idli Sambhar (2 pcs)', 'Steamed rice cakes with lentil soup', 40, 'Breakfast', true, 5, 180),
  
  -- Lunch
  ('Dal Rice', 'Yellow lentil curry with steamed rice', 60, 'Lunch', true, 15, 450),
  ('Rajma Chawal', 'Kidney bean curry with rice - comfort food', 65, 'Lunch', true, 15, 480),
  ('Paneer Bhurji with Roti', 'Scrambled cottage cheese with 2 rotis', 80, 'Lunch', true, 12, 420),
  ('Chicken Curry with Rice', 'Spiced chicken curry with rice', 100, 'Lunch', false, 20, 550),
  ('Thali (Veg)', 'Dal, sabzi, rice, 2 rotis, papad, pickle', 120, 'Lunch', true, 10, 650),
  ('Thali (Non-Veg)', 'Chicken curry, rice, 2 rotis, papad, pickle', 150, 'Lunch', false, 10, 720),
  
  -- Snacks
  ('Samosa (2 pcs)', 'Crispy pastry filled with spiced potatoes', 30, 'Snacks', true, 5, 240),
  ('Pav Bhaji', 'Mixed vegetable mash with buttered buns', 60, 'Snacks', true, 10, 380),
  ('Misal Pav', 'Spicy sprout curry with bread', 55, 'Snacks', true, 8, 320),
  ('French Fries', 'Crispy salted potato fries', 50, 'Snacks', true, 8, 290),
  ('Maggi Noodles', 'Classic masala instant noodles', 40, 'Snacks', true, 5, 350),
  ('Grilled Sandwich', 'Cheese and vegetable toasted sandwich', 65, 'Snacks', true, 7, 310),

  -- Beverages
  ('Cutting Chai', 'Strong Mumbai-style half cup tea', 10, 'Beverages', true, 3, 40),
  ('Masala Chai', 'Ginger and spice-infused tea', 15, 'Beverages', true, 3, 50),
  ('Cold Coffee', 'Chilled blended coffee with milk', 50, 'Beverages', true, 5, 180),
  ('Lassi (Sweet)', 'Chilled sweet yogurt drink', 40, 'Beverages', true, 3, 200),
  ('Fresh Lime Soda', 'Sparkling lime juice, sweet or salted', 35, 'Beverages', true, 2, 60),
  ('Buttermilk', 'Spiced chaas / mattha', 20, 'Beverages', true, 2, 40),

  -- Combos
  ('Samosa + Chai Combo', 'Two samosas with a cutting chai', 38, 'Combos', true, 5, 280),
  ('Vada Pav + Cold Coffee', 'Classic combo for any time of day', 65, 'Combos', true, 5, 460),
  ('Student Special Combo', 'Grilled sandwich + cold coffee + fries', 150, 'Combos', true, 10, 780)
;


-- ============================================================
-- 5. REALTIME (Enable for live order updates)
-- Run in Supabase: Database → Replication → enable for 'orders' table
-- ============================================================
-- In Supabase Dashboard:
-- 1. Go to Database → Replication
-- 2. Under "Supabase Realtime" find the 'orders' table
-- 3. Toggle ON for INSERT, UPDATE, DELETE
