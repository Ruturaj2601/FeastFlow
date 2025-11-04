/*
  # Food Ordering System Database Schema

  ## Overview
  Complete database schema for an online food ordering platform with real-time tracking,
  reviews, and personalized recommendations.

  ## 1. New Tables

  ### `restaurants`
  - `id` (uuid, primary key) - Unique restaurant identifier
  - `name` (text) - Restaurant name
  - `description` (text) - Restaurant description
  - `image_url` (text) - Restaurant image
  - `cuisine_type` (text) - Type of cuisine
  - `rating` (numeric) - Average rating
  - `delivery_time` (integer) - Estimated delivery time in minutes
  - `minimum_order` (numeric) - Minimum order amount
  - `delivery_fee` (numeric) - Delivery fee
  - `is_active` (boolean) - Whether restaurant is accepting orders
  - `created_at` (timestamptz) - Creation timestamp

  ### `menu_items`
  - `id` (uuid, primary key) - Unique menu item identifier
  - `restaurant_id` (uuid, foreign key) - Reference to restaurant
  - `name` (text) - Item name
  - `description` (text) - Item description
  - `price` (numeric) - Item price
  - `image_url` (text) - Item image
  - `category` (text) - Item category (appetizer, main, dessert, etc.)
  - `is_available` (boolean) - Whether item is available
  - `is_vegetarian` (boolean) - Vegetarian flag
  - `is_vegan` (boolean) - Vegan flag
  - `spice_level` (integer) - Spice level (0-5)
  - `created_at` (timestamptz) - Creation timestamp

  ### `orders`
  - `id` (uuid, primary key) - Unique order identifier
  - `user_id` (uuid, foreign key) - Reference to user
  - `restaurant_id` (uuid, foreign key) - Reference to restaurant
  - `status` (text) - Order status (pending, confirmed, preparing, out_for_delivery, delivered, cancelled)
  - `total_amount` (numeric) - Total order amount
  - `delivery_fee` (numeric) - Delivery fee for this order
  - `delivery_address` (text) - Delivery address
  - `phone_number` (text) - Contact phone number
  - `special_instructions` (text) - Special instructions
  - `payment_status` (text) - Payment status (pending, completed, failed, refunded)
  - `payment_intent_id` (text) - Stripe payment intent ID
  - `created_at` (timestamptz) - Creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ### `order_items`
  - `id` (uuid, primary key) - Unique order item identifier
  - `order_id` (uuid, foreign key) - Reference to order
  - `menu_item_id` (uuid, foreign key) - Reference to menu item
  - `quantity` (integer) - Quantity ordered
  - `price` (numeric) - Price at time of order
  - `special_requests` (text) - Special requests for this item

  ### `reviews`
  - `id` (uuid, primary key) - Unique review identifier
  - `user_id` (uuid, foreign key) - Reference to user
  - `restaurant_id` (uuid, foreign key) - Reference to restaurant
  - `order_id` (uuid, foreign key) - Reference to order
  - `rating` (integer) - Rating (1-5)
  - `comment` (text) - Review comment
  - `created_at` (timestamptz) - Creation timestamp

  ### `user_preferences`
  - `id` (uuid, primary key) - Unique preference identifier
  - `user_id` (uuid, foreign key) - Reference to user
  - `favorite_cuisines` (text[]) - Array of favorite cuisines
  - `dietary_restrictions` (text[]) - Array of dietary restrictions
  - `preferred_spice_level` (integer) - Preferred spice level
  - `created_at` (timestamptz) - Creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ### `user_profiles`
  - `id` (uuid, primary key, references auth.users) - User identifier
  - `full_name` (text) - User's full name
  - `email` (text) - User's email
  - `phone_number` (text) - User's phone number
  - `default_address` (text) - Default delivery address
  - `created_at` (timestamptz) - Creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ## 2. Security

  ### Row Level Security (RLS)
  - All tables have RLS enabled
  - Users can read their own profiles, orders, and reviews
  - Users can read all restaurants and menu items
  - Users can create orders and reviews for themselves
  - Only authenticated users can place orders

  ## 3. Indexes
  - Created indexes for common queries to optimize performance
  - Foreign key relationships for data integrity
*/

-- Create user_profiles table
CREATE TABLE IF NOT EXISTS user_profiles (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name text NOT NULL,
  email text NOT NULL,
  phone_number text,
  default_address text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Create restaurants table
CREATE TABLE IF NOT EXISTS restaurants (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  description text NOT NULL,
  image_url text,
  cuisine_type text NOT NULL,
  rating numeric DEFAULT 0 CHECK (rating >= 0 AND rating <= 5),
  delivery_time integer DEFAULT 30,
  minimum_order numeric DEFAULT 0,
  delivery_fee numeric DEFAULT 0,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now()
);

-- Create menu_items table
CREATE TABLE IF NOT EXISTS menu_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  restaurant_id uuid REFERENCES restaurants(id) ON DELETE CASCADE,
  name text NOT NULL,
  description text NOT NULL,
  price numeric NOT NULL CHECK (price >= 0),
  image_url text,
  category text NOT NULL,
  is_available boolean DEFAULT true,
  is_vegetarian boolean DEFAULT false,
  is_vegan boolean DEFAULT false,
  spice_level integer DEFAULT 0 CHECK (spice_level >= 0 AND spice_level <= 5),
  created_at timestamptz DEFAULT now()
);

-- Create orders table
CREATE TABLE IF NOT EXISTS orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE,
  restaurant_id uuid REFERENCES restaurants(id) ON DELETE CASCADE,
  status text DEFAULT 'pending' CHECK (status IN ('pending', 'confirmed', 'preparing', 'out_for_delivery', 'delivered', 'cancelled')),
  total_amount numeric NOT NULL CHECK (total_amount >= 0),
  delivery_fee numeric DEFAULT 0,
  delivery_address text NOT NULL,
  phone_number text NOT NULL,
  special_instructions text,
  payment_status text DEFAULT 'pending' CHECK (payment_status IN ('pending', 'completed', 'failed', 'refunded')),
  payment_intent_id text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Create order_items table
CREATE TABLE IF NOT EXISTS order_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid REFERENCES orders(id) ON DELETE CASCADE,
  menu_item_id uuid REFERENCES menu_items(id) ON DELETE CASCADE,
  quantity integer NOT NULL CHECK (quantity > 0),
  price numeric NOT NULL CHECK (price >= 0),
  special_requests text
);

-- Create reviews table
CREATE TABLE IF NOT EXISTS reviews (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE,
  restaurant_id uuid REFERENCES restaurants(id) ON DELETE CASCADE,
  order_id uuid REFERENCES orders(id) ON DELETE CASCADE,
  rating integer NOT NULL CHECK (rating >= 1 AND rating <= 5),
  comment text,
  created_at timestamptz DEFAULT now(),
  UNIQUE(user_id, order_id)
);

-- Create user_preferences table
CREATE TABLE IF NOT EXISTS user_preferences (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE UNIQUE,
  favorite_cuisines text[] DEFAULT '{}',
  dietary_restrictions text[] DEFAULT '{}',
  preferred_spice_level integer DEFAULT 0 CHECK (preferred_spice_level >= 0 AND preferred_spice_level <= 5),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Create indexes for performance
CREATE INDEX IF NOT EXISTS idx_menu_items_restaurant ON menu_items(restaurant_id);
CREATE INDEX IF NOT EXISTS idx_orders_user ON orders(user_id);
CREATE INDEX IF NOT EXISTS idx_orders_restaurant ON orders(restaurant_id);
CREATE INDEX IF NOT EXISTS idx_order_items_order ON order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_reviews_restaurant ON reviews(restaurant_id);
CREATE INDEX IF NOT EXISTS idx_reviews_user ON reviews(user_id);

-- Enable Row Level Security
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE restaurants ENABLE ROW LEVEL SECURITY;
ALTER TABLE menu_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_preferences ENABLE ROW LEVEL SECURITY;

-- RLS Policies for user_profiles
CREATE POLICY "Users can view own profile"
  ON user_profiles FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Users can insert own profile"
  ON user_profiles FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON user_profiles FOR UPDATE
  TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

-- RLS Policies for restaurants
CREATE POLICY "Anyone can view active restaurants"
  ON restaurants FOR SELECT
  USING (is_active = true);

-- RLS Policies for menu_items
CREATE POLICY "Anyone can view available menu items"
  ON menu_items FOR SELECT
  USING (is_available = true);

-- RLS Policies for orders
CREATE POLICY "Users can view own orders"
  ON orders FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can create own orders"
  ON orders FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own orders"
  ON orders FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- RLS Policies for order_items
CREATE POLICY "Users can view own order items"
  ON order_items FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM orders
      WHERE orders.id = order_items.order_id
      AND orders.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can create own order items"
  ON order_items FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM orders
      WHERE orders.id = order_items.order_id
      AND orders.user_id = auth.uid()
    )
  );

-- RLS Policies for reviews
CREATE POLICY "Anyone can view reviews"
  ON reviews FOR SELECT
  USING (true);

CREATE POLICY "Users can create own reviews"
  ON reviews FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own reviews"
  ON reviews FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own reviews"
  ON reviews FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- RLS Policies for user_preferences
CREATE POLICY "Users can view own preferences"
  ON user_preferences FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own preferences"
  ON user_preferences FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own preferences"
  ON user_preferences FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Triggers for updated_at
CREATE TRIGGER update_user_profiles_updated_at
  BEFORE UPDATE ON user_profiles
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_orders_updated_at
  BEFORE UPDATE ON orders
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_user_preferences_updated_at
  BEFORE UPDATE ON user_preferences
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();