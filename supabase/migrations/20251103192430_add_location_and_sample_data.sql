/*
  # Add Location Support and Sample Data

  ## Overview
  This migration adds geolocation support to restaurants and seeds the database with sample data
  to resolve the issue where no restaurants are displayed to users.

  ## 1. Schema Changes

  ### Add Location Columns to `restaurants`
  - `latitude` (numeric) - Restaurant latitude coordinate
  - `longitude` (numeric) - Restaurant longitude coordinate
  - `address` (text) - Full street address
  - `city` (text) - City name
  - `postal_code` (text) - Postal/ZIP code

  ## 2. Sample Data

  ### Sample Restaurants
  - Added 12 diverse restaurants across different cuisines
  - Includes realistic coordinates for various locations
  - All restaurants are active and ready for orders
  - Includes high-quality stock images from Pexels

  ### Sample Menu Items
  - Added 3-5 menu items per restaurant
  - Varied categories (appetizers, mains, desserts, beverages)
  - Dietary information included (vegetarian, vegan, spice levels)
  - Realistic pricing

  ## 3. Indexes
  - Added spatial index for location-based queries
  - Added index on city for filtering

  ## 4. Functions
  - Added distance calculation function using Haversine formula
*/

-- Add location columns to restaurants table
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'restaurants' AND column_name = 'latitude'
  ) THEN
    ALTER TABLE restaurants ADD COLUMN latitude numeric;
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'restaurants' AND column_name = 'longitude'
  ) THEN
    ALTER TABLE restaurants ADD COLUMN longitude numeric;
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'restaurants' AND column_name = 'address'
  ) THEN
    ALTER TABLE restaurants ADD COLUMN address text;
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'restaurants' AND column_name = 'city'
  ) THEN
    ALTER TABLE restaurants ADD COLUMN city text;
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'restaurants' AND column_name = 'postal_code'
  ) THEN
    ALTER TABLE restaurants ADD COLUMN postal_code text;
  END IF;
END $$;

-- Create function to calculate distance between two points (Haversine formula)
CREATE OR REPLACE FUNCTION calculate_distance(
  lat1 numeric,
  lon1 numeric,
  lat2 numeric,
  lon2 numeric
)
RETURNS numeric AS $$
DECLARE
  earth_radius numeric := 6371;
  dlat numeric;
  dlon numeric;
  a numeric;
  c numeric;
BEGIN
  dlat := radians(lat2 - lat1);
  dlon := radians(lon2 - lon1);
  
  a := sin(dlat/2) * sin(dlat/2) + 
       cos(radians(lat1)) * cos(radians(lat2)) * 
       sin(dlon/2) * sin(dlon/2);
  
  c := 2 * atan2(sqrt(a), sqrt(1-a));
  
  RETURN earth_radius * c;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- Create indexes for location-based queries
CREATE INDEX IF NOT EXISTS idx_restaurants_location ON restaurants(latitude, longitude);
CREATE INDEX IF NOT EXISTS idx_restaurants_city ON restaurants(city);

-- Insert sample restaurants
INSERT INTO restaurants (name, description, image_url, cuisine_type, rating, delivery_time, minimum_order, delivery_fee, is_active, latitude, longitude, address, city, postal_code)
VALUES
  ('Bella Italia', 'Authentic Italian cuisine with fresh pasta and wood-fired pizzas', 'https://images.pexels.com/photos/1581384/pexels-photo-1581384.jpeg', 'Italian', 4.8, 35, 15.00, 3.99, true, 40.7589, -73.9851, '123 Broadway', 'New York', '10001'),
  ('Sushi Paradise', 'Premium Japanese sushi and sashimi prepared by master chefs', 'https://images.pexels.com/photos/1858175/pexels-photo-1858175.jpeg', 'Japanese', 4.9, 40, 20.00, 4.99, true, 40.7614, -73.9776, '456 Park Ave', 'New York', '10022'),
  ('Spice Garden', 'Traditional Indian dishes with aromatic spices and vegetarian options', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', 'Indian', 4.6, 30, 12.00, 2.99, true, 40.7505, -73.9934, '789 5th Ave', 'New York', '10019'),
  ('Dragon Wok', 'Authentic Chinese cuisine with Szechuan and Cantonese specialties', 'https://images.pexels.com/photos/1410235/pexels-photo-1410235.jpeg', 'Chinese', 4.7, 25, 10.00, 2.99, true, 40.7282, -73.9942, '321 Canal St', 'New York', '10013'),
  ('Taco Fiesta', 'Fresh Mexican street food with handmade tortillas and salsas', 'https://images.pexels.com/photos/2092507/pexels-photo-2092507.jpeg', 'Mexican', 4.5, 20, 8.00, 1.99, true, 40.7489, -73.9680, '567 Lexington Ave', 'New York', '10017'),
  ('Le Petit Bistro', 'Classic French cuisine in an elegant dining experience', 'https://images.pexels.com/photos/1537635/pexels-photo-1537635.jpeg', 'French', 4.9, 45, 25.00, 5.99, true, 40.7614, -73.9776, '890 Madison Ave', 'New York', '10065'),
  ('Thai Orchid', 'Authentic Thai dishes with bold flavors and fresh ingredients', 'https://images.pexels.com/photos/1640772/pexels-photo-1640772.jpeg', 'Thai', 4.6, 30, 12.00, 3.49, true, 40.7580, -73.9855, '234 Broadway', 'New York', '10007'),
  ('Mediterranean Grill', 'Healthy Mediterranean cuisine with grilled meats and fresh salads', 'https://images.pexels.com/photos/1279330/pexels-photo-1279330.jpeg', 'Mediterranean', 4.7, 35, 15.00, 3.99, true, 40.7484, -73.9857, '678 3rd Ave', 'New York', '10016'),
  ('BBQ Smokehouse', 'Slow-smoked meats with homemade BBQ sauces and southern sides', 'https://images.pexels.com/photos/1633578/pexels-photo-1633578.jpeg', 'American', 4.8, 40, 18.00, 4.49, true, 40.7589, -73.9851, '901 West St', 'New York', '10014'),
  ('Veggie Delight', 'Plant-based cuisine with creative vegan and vegetarian dishes', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', 'Vegan', 4.7, 25, 10.00, 2.99, true, 40.7282, -73.9942, '345 Greene St', 'New York', '10012'),
  ('Seoul Kitchen', 'Traditional Korean dishes including BBQ, bibimbap, and kimchi', 'https://images.pexels.com/photos/1907228/pexels-photo-1907228.jpeg', 'Korean', 4.8, 35, 15.00, 3.99, true, 40.7505, -73.9934, '789 7th Ave', 'New York', '10036'),
  ('Pizza Palace', 'New York-style pizza with fresh toppings and crispy thin crust', 'https://images.pexels.com/photos/1566837/pexels-photo-1566837.jpeg', 'Italian', 4.6, 25, 10.00, 2.49, true, 40.7489, -73.9680, '456 2nd Ave', 'New York', '10010')
ON CONFLICT (id) DO NOTHING;

-- Store restaurant IDs for menu items
DO $$
DECLARE
  bella_id uuid;
  sushi_id uuid;
  spice_id uuid;
  dragon_id uuid;
  taco_id uuid;
  bistro_id uuid;
  thai_id uuid;
  med_id uuid;
  bbq_id uuid;
  veggie_id uuid;
  seoul_id uuid;
  pizza_id uuid;
BEGIN
  -- Get restaurant IDs
  SELECT id INTO bella_id FROM restaurants WHERE name = 'Bella Italia' LIMIT 1;
  SELECT id INTO sushi_id FROM restaurants WHERE name = 'Sushi Paradise' LIMIT 1;
  SELECT id INTO spice_id FROM restaurants WHERE name = 'Spice Garden' LIMIT 1;
  SELECT id INTO dragon_id FROM restaurants WHERE name = 'Dragon Wok' LIMIT 1;
  SELECT id INTO taco_id FROM restaurants WHERE name = 'Taco Fiesta' LIMIT 1;
  SELECT id INTO bistro_id FROM restaurants WHERE name = 'Le Petit Bistro' LIMIT 1;
  SELECT id INTO thai_id FROM restaurants WHERE name = 'Thai Orchid' LIMIT 1;
  SELECT id INTO med_id FROM restaurants WHERE name = 'Mediterranean Grill' LIMIT 1;
  SELECT id INTO bbq_id FROM restaurants WHERE name = 'BBQ Smokehouse' LIMIT 1;
  SELECT id INTO veggie_id FROM restaurants WHERE name = 'Veggie Delight' LIMIT 1;
  SELECT id INTO seoul_id FROM restaurants WHERE name = 'Seoul Kitchen' LIMIT 1;
  SELECT id INTO pizza_id FROM restaurants WHERE name = 'Pizza Palace' LIMIT 1;

  -- Bella Italia menu items
  IF bella_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (bella_id, 'Margherita Pizza', 'Classic pizza with tomato, mozzarella, and fresh basil', 16.99, 'https://images.pexels.com/photos/2147491/pexels-photo-2147491.jpeg', 'Main Course', true, true, false, 0),
      (bella_id, 'Fettuccine Alfredo', 'Creamy pasta with parmesan cheese and butter', 18.99, 'https://images.pexels.com/photos/1437267/pexels-photo-1437267.jpeg', 'Main Course', true, true, false, 0),
      (bella_id, 'Bruschetta', 'Toasted bread with tomatoes, garlic, and olive oil', 8.99, 'https://images.pexels.com/photos/1116558/pexels-photo-1116558.jpeg', 'Appetizer', true, true, true, 0),
      (bella_id, 'Tiramisu', 'Classic Italian dessert with espresso and mascarpone', 7.99, 'https://images.pexels.com/photos/6880219/pexels-photo-6880219.jpeg', 'Dessert', true, true, false, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Sushi Paradise menu items
  IF sushi_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (sushi_id, 'Dragon Roll', 'Eel, cucumber, and avocado topped with tobiko', 16.99, 'https://images.pexels.com/photos/357756/pexels-photo-357756.jpeg', 'Main Course', true, false, false, 1),
      (sushi_id, 'Salmon Sashimi', 'Fresh sliced salmon served with wasabi and soy sauce', 22.99, 'https://images.pexels.com/photos/1343504/pexels-photo-1343504.jpeg', 'Main Course', true, false, false, 0),
      (sushi_id, 'Miso Soup', 'Traditional Japanese soup with tofu and seaweed', 4.99, 'https://images.pexels.com/photos/5773508/pexels-photo-5773508.jpeg', 'Appetizer', true, true, true, 0),
      (sushi_id, 'Vegetable Tempura', 'Lightly battered and fried seasonal vegetables', 12.99, 'https://images.pexels.com/photos/2233729/pexels-photo-2233729.jpeg', 'Appetizer', true, true, false, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Spice Garden menu items
  IF spice_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (spice_id, 'Chicken Tikka Masala', 'Tender chicken in creamy tomato curry sauce', 17.99, 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', 'Main Course', true, false, false, 3),
      (spice_id, 'Vegetable Biryani', 'Fragrant basmati rice with mixed vegetables and spices', 14.99, 'https://images.pexels.com/photos/2456435/pexels-photo-2456435.jpeg', 'Main Course', true, true, true, 2),
      (spice_id, 'Samosas', 'Crispy pastries filled with spiced potatoes and peas', 6.99, 'https://images.pexels.com/photos/4449068/pexels-photo-4449068.jpeg', 'Appetizer', true, true, true, 2),
      (spice_id, 'Garlic Naan', 'Oven-baked flatbread with garlic and butter', 3.99, 'https://images.pexels.com/photos/6607343/pexels-photo-6607343.jpeg', 'Side', true, true, false, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Dragon Wok menu items
  IF dragon_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (dragon_id, 'Kung Pao Chicken', 'Spicy stir-fried chicken with peanuts and vegetables', 15.99, 'https://images.pexels.com/photos/2313686/pexels-photo-2313686.jpeg', 'Main Course', true, false, false, 4),
      (dragon_id, 'Sweet and Sour Pork', 'Crispy pork in tangy sweet and sour sauce', 16.99, 'https://images.pexels.com/photos/1410238/pexels-photo-1410238.jpeg', 'Main Course', true, false, false, 1),
      (dragon_id, 'Spring Rolls', 'Crispy rolls filled with vegetables', 5.99, 'https://images.pexels.com/photos/2347311/pexels-photo-2347311.jpeg', 'Appetizer', true, true, true, 0),
      (dragon_id, 'Fried Rice', 'Wok-fried rice with eggs and vegetables', 11.99, 'https://images.pexels.com/photos/1410236/pexels-photo-1410236.jpeg', 'Main Course', true, true, false, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Taco Fiesta menu items
  IF taco_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (taco_id, 'Carne Asada Tacos', 'Grilled steak tacos with onions, cilantro, and lime', 12.99, 'https://images.pexels.com/photos/4958792/pexels-photo-4958792.jpeg', 'Main Course', true, false, false, 2),
      (taco_id, 'Chicken Burrito', 'Large flour tortilla filled with chicken, rice, and beans', 13.99, 'https://images.pexels.com/photos/2098085/pexels-photo-2098085.jpeg', 'Main Course', true, false, false, 2),
      (taco_id, 'Guacamole and Chips', 'Fresh avocado dip with crispy tortilla chips', 8.99, 'https://images.pexels.com/photos/2092906/pexels-photo-2092906.jpeg', 'Appetizer', true, true, true, 1),
      (taco_id, 'Churros', 'Fried dough pastries with cinnamon sugar', 6.99, 'https://images.pexels.com/photos/3622479/pexels-photo-3622479.jpeg', 'Dessert', true, true, false, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Le Petit Bistro menu items
  IF bistro_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (bistro_id, 'Coq au Vin', 'Braised chicken in red wine with mushrooms and onions', 28.99, 'https://images.pexels.com/photos/262978/pexels-photo-262978.jpeg', 'Main Course', true, false, false, 0),
      (bistro_id, 'Beef Bourguignon', 'Slow-cooked beef stew in burgundy wine sauce', 32.99, 'https://images.pexels.com/photos/1268558/pexels-photo-1268558.jpeg', 'Main Course', true, false, false, 0),
      (bistro_id, 'French Onion Soup', 'Rich broth with caramelized onions and melted cheese', 9.99, 'https://images.pexels.com/photos/539451/pexels-photo-539451.jpeg', 'Appetizer', true, true, false, 0),
      (bistro_id, 'Crème Brûlée', 'Vanilla custard with caramelized sugar crust', 10.99, 'https://images.pexels.com/photos/7474040/pexels-photo-7474040.jpeg', 'Dessert', true, true, false, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Thai Orchid menu items
  IF thai_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (thai_id, 'Pad Thai', 'Stir-fried rice noodles with shrimp, eggs, and peanuts', 14.99, 'https://images.pexels.com/photos/1410235/pexels-photo-1410235.jpeg', 'Main Course', true, false, false, 2),
      (thai_id, 'Green Curry', 'Spicy coconut curry with bamboo shoots and basil', 15.99, 'https://images.pexels.com/photos/2679501/pexels-photo-2679501.jpeg', 'Main Course', true, true, true, 4),
      (thai_id, 'Tom Yum Soup', 'Hot and sour soup with lemongrass and mushrooms', 7.99, 'https://images.pexels.com/photos/8601654/pexels-photo-8601654.jpeg', 'Appetizer', true, false, false, 3),
      (thai_id, 'Mango Sticky Rice', 'Sweet sticky rice with fresh mango and coconut milk', 7.99, 'https://images.pexels.com/photos/1070968/pexels-photo-1070968.jpeg', 'Dessert', true, true, true, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Mediterranean Grill menu items
  IF med_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (med_id, 'Chicken Souvlaki', 'Grilled chicken skewers with tzatziki sauce', 16.99, 'https://images.pexels.com/photos/6578899/pexels-photo-6578899.jpeg', 'Main Course', true, false, false, 1),
      (med_id, 'Falafel Wrap', 'Crispy chickpea patties with hummus and vegetables', 11.99, 'https://images.pexels.com/photos/6613346/pexels-photo-6613346.jpeg', 'Main Course', true, true, true, 0),
      (med_id, 'Greek Salad', 'Fresh tomatoes, cucumbers, olives, and feta cheese', 9.99, 'https://images.pexels.com/photos/1213710/pexels-photo-1213710.jpeg', 'Appetizer', true, true, false, 0),
      (med_id, 'Baklava', 'Layered pastry with honey and chopped nuts', 6.99, 'https://images.pexels.com/photos/13814644/pexels-photo-13814644.jpeg', 'Dessert', true, true, false, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- BBQ Smokehouse menu items
  IF bbq_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (bbq_id, 'Pulled Pork Sandwich', 'Slow-smoked pulled pork with coleslaw', 14.99, 'https://images.pexels.com/photos/4518843/pexels-photo-4518843.jpeg', 'Main Course', true, false, false, 1),
      (bbq_id, 'BBQ Ribs', 'Fall-off-the-bone ribs with signature BBQ sauce', 24.99, 'https://images.pexels.com/photos/1633578/pexels-photo-1633578.jpeg', 'Main Course', true, false, false, 2),
      (bbq_id, 'Mac and Cheese', 'Creamy baked macaroni and cheese', 7.99, 'https://images.pexels.com/photos/7251769/pexels-photo-7251769.jpeg', 'Side', true, true, false, 0),
      (bbq_id, 'Cornbread', 'Sweet and moist homemade cornbread', 4.99, 'https://images.pexels.com/photos/6544375/pexels-photo-6544375.jpeg', 'Side', true, true, false, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Veggie Delight menu items
  IF veggie_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (veggie_id, 'Beyond Burger', 'Plant-based burger with lettuce, tomato, and vegan cheese', 15.99, 'https://images.pexels.com/photos/1639557/pexels-photo-1639557.jpeg', 'Main Course', true, true, true, 0),
      (veggie_id, 'Buddha Bowl', 'Quinoa, roasted vegetables, and tahini dressing', 13.99, 'https://images.pexels.com/photos/1640770/pexels-photo-1640770.jpeg', 'Main Course', true, true, true, 0),
      (veggie_id, 'Cauliflower Wings', 'Buffalo-style cauliflower with vegan ranch', 9.99, 'https://images.pexels.com/photos/5677682/pexels-photo-5677682.jpeg', 'Appetizer', true, true, true, 2),
      (veggie_id, 'Vegan Chocolate Cake', 'Rich chocolate cake made without dairy or eggs', 7.99, 'https://images.pexels.com/photos/1721932/pexels-photo-1721932.jpeg', 'Dessert', true, true, true, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Seoul Kitchen menu items
  IF seoul_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (seoul_id, 'Bulgogi', 'Marinated grilled beef with vegetables and rice', 18.99, 'https://images.pexels.com/photos/3297882/pexels-photo-3297882.jpeg', 'Main Course', true, false, false, 2),
      (seoul_id, 'Bibimbap', 'Mixed rice bowl with vegetables, egg, and gochujang', 15.99, 'https://images.pexels.com/photos/4518844/pexels-photo-4518844.jpeg', 'Main Course', true, true, false, 3),
      (seoul_id, 'Korean Fried Chicken', 'Crispy chicken wings with spicy or soy glaze', 16.99, 'https://images.pexels.com/photos/2233729/pexels-photo-2233729.jpeg', 'Main Course', true, false, false, 3),
      (seoul_id, 'Kimchi Pancake', 'Savory pancake with fermented cabbage', 8.99, 'https://images.pexels.com/photos/4518844/pexels-photo-4518844.jpeg', 'Appetizer', true, true, true, 3)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Pizza Palace menu items
  IF pizza_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, image_url, category, is_available, is_vegetarian, is_vegan, spice_level)
    VALUES
      (pizza_id, 'Pepperoni Pizza', 'Classic New York pizza with pepperoni', 17.99, 'https://images.pexels.com/photos/708587/pexels-photo-708587.jpeg', 'Main Course', true, false, false, 0),
      (pizza_id, 'Meat Lovers Pizza', 'Loaded with pepperoni, sausage, bacon, and ham', 19.99, 'https://images.pexels.com/photos/315755/pexels-photo-315755.jpeg', 'Main Course', true, false, false, 0),
      (pizza_id, 'Veggie Supreme', 'Fresh vegetables with mozzarella cheese', 16.99, 'https://images.pexels.com/photos/1653877/pexels-photo-1653877.jpeg', 'Main Course', true, true, false, 0),
      (pizza_id, 'Garlic Knots', 'Baked dough knots with garlic and parmesan', 6.99, 'https://images.pexels.com/photos/1279330/pexels-photo-1279330.jpeg', 'Appetizer', true, true, false, 0)
    ON CONFLICT DO NOTHING;
  END IF;

END $$;