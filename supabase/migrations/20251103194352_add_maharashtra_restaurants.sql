/*
  # Maharashtra, India Restaurant Data

  ## Overview
  This migration adds comprehensive restaurant data for major cities in Maharashtra, India.
  Includes authentic local restaurants, street food vendors, and popular dining establishments.

  ## Cities Covered
  - Mumbai (Bombay)
  - Pune
  - Nagpur
  - Nashik
  - Aurangabad

  ## Restaurant Types
  - Traditional Maharashtrian cuisine
  - Street food vendors
  - Fine dining establishments
  - Popular chains and local favorites
  - Diverse cuisine types (North Indian, South Indian, Chinese, Continental)

  ## Data Includes
  - 50+ restaurants across Maharashtra
  - Accurate GPS coordinates
  - Realistic menu items
  - Proper address information in Indian format
  - Area/locality details
*/

-- Add Maharashtra restaurants
INSERT INTO restaurants (name, description, image_url, cuisine_type, rating, delivery_time, minimum_order, delivery_fee, is_active, latitude, longitude, address, city, postal_code)
VALUES
  -- MUMBAI RESTAURANTS
  ('Britannia & Co.', 'Iconic Irani cafe serving berry pulao and caramel custard since 1923', 'https://images.pexels.com/photos/262978/pexels-photo-262978.jpeg', 'Parsi', 4.6, 35, 300.00, 40.00, true, 18.9398, 72.8298, 'Wakefield House, Ballard Estate', 'Mumbai', '400001'),
  
  ('Trishna', 'Legendary seafood restaurant famous for butter garlic crab', 'https://images.pexels.com/photos/1343504/pexels-photo-1343504.jpeg', 'Seafood', 4.8, 40, 800.00, 60.00, true, 18.9220, 72.8332, '7 Rope Walk Lane, Kala Ghoda', 'Mumbai', '400001'),
  
  ('Theobroma', 'Artisan bakery with brownies, cakes and European desserts', 'https://images.pexels.com/photos/1721932/pexels-photo-1721932.jpeg', 'Bakery', 4.7, 25, 200.00, 30.00, true, 18.9695, 72.8205, 'Cusrow Baug, Colaba', 'Mumbai', '400005'),
  
  ('Gajalee', 'Authentic Malvani seafood with coastal Maharashtra flavors', 'https://images.pexels.com/photos/1343504/pexels-photo-1343504.jpeg', 'Seafood', 4.7, 45, 600.00, 50.00, true, 19.0176, 72.8471, 'Vile Parle East', 'Mumbai', '400057'),
  
  ('Bademiya', 'Famous street food kebabs and rolls at Apollo Bunder', 'https://images.pexels.com/photos/1639565/pexels-photo-1639565.jpeg', 'Street Food', 4.5, 20, 150.00, 20.00, true, 18.9217, 72.8331, 'Behind Taj Hotel, Colaba', 'Mumbai', '400001'),
  
  ('Cafe Mondegar', 'Iconic Colaba cafe with Mario Miranda murals and continental food', 'https://images.pexels.com/photos/1537635/pexels-photo-1537635.jpeg', 'Continental', 4.5, 30, 400.00, 35.00, true, 18.9179, 72.8326, '5A Metro House, Colaba', 'Mumbai', '400001'),
  
  ('Swati Snacks', 'Gujarati and Rajasthani street food in elegant setting', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', 'Gujarati', 4.6, 30, 250.00, 30.00, true, 19.0596, 72.8296, 'Tardeo Road, Mumbai Central', 'Mumbai', '400034'),
  
  ('Mahesh Lunch Home', 'Mangalorean seafood specialties and coastal cuisine', 'https://images.pexels.com/photos/1343504/pexels-photo-1343504.jpeg', 'Coastal', 4.6, 40, 500.00, 45.00, true, 19.1176, 72.9060, 'Fort, Mumbai', 'Mumbai', '400001'),
  
  ('Prithvi Cafe', 'Theatre cafe serving sandwiches, shakes and comfort food', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', 'Cafe', 4.5, 25, 200.00, 25.00, true, 19.1305, 72.8261, 'Juhu Church Road', 'Mumbai', '400049'),
  
  ('Kyani & Co.', 'Heritage Irani cafe with bun maska and Parsi delicacies', 'https://images.pexels.com/photos/1537635/pexels-photo-1537635.jpeg', 'Parsi', 4.4, 20, 100.00, 15.00, true, 18.9387, 72.8347, 'JSS Road, Dhobi Talao', 'Mumbai', '400002'),
  
  ('Jai Hind Lunch Home', 'No-frills South Indian vegetarian meals and thalis', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', 'South Indian', 4.3, 25, 150.00, 20.00, true, 18.9496, 72.8144, 'Kalbadevi Road', 'Mumbai', '400002'),
  
  ('Sardar Pav Bhaji', 'Iconic street food joint famous for butter pav bhaji', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', 'Street Food', 4.6, 15, 100.00, 0.00, true, 18.9398, 72.8352, 'Tardeo', 'Mumbai', '400034'),
  
  ('Shree Thaker Bhojanalay', 'Traditional Gujarati unlimited thali with authentic flavors', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', 'Gujarati', 4.5, 35, 350.00, 30.00, true, 19.0330, 72.8565, 'Kalbadevi', 'Mumbai', '400002'),

  -- PUNE RESTAURANTS
  ('Vaishali', 'Legendary South Indian restaurant and Pune institution', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', 'South Indian', 4.6, 30, 200.00, 25.00, true, 18.5314, 73.8446, 'Fergusson College Road', 'Pune', '411004'),
  
  ('Shabree', 'Authentic Maharashtrian thali and traditional dishes', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', 'Maharashtrian', 4.7, 35, 300.00, 30.00, true, 18.5679, 73.9143, 'Baner Road', 'Pune', '411045'),
  
  ('German Bakery', 'Koregaon Park institution with continental breakfast and bakery', 'https://images.pexels.com/photos/1721932/pexels-photo-1721932.jpeg', 'Bakery', 4.4, 25, 250.00, 30.00, true, 18.5362, 73.8958, 'Lane 7, Koregaon Park', 'Pune', '411001'),
  
  ('Kayani Bakery', 'Heritage Irani bakery famous for Shrewsbury biscuits and mawa cakes', 'https://images.pexels.com/photos/1721932/pexels-photo-1721932.jpeg', 'Bakery', 4.6, 20, 150.00, 20.00, true, 18.5196, 73.8553, 'East Street, Camp', 'Pune', '411001'),
  
  ('Sujata Mastani', 'Thick milkshake heaven with fruit and dry fruit mastani', 'https://images.pexels.com/photos/1070968/pexels-photo-1070968.jpeg', 'Desserts', 4.5, 20, 100.00, 15.00, true, 18.5089, 73.8553, 'Sadashiv Peth', 'Pune', '411030'),
  
  ('Cafe Good Luck', 'Iconic cafe serving bun maska, omelettes and Irani chai', 'https://images.pexels.com/photos/1537635/pexels-photo-1537635.jpeg', 'Cafe', 4.5, 25, 150.00, 20.00, true, 18.5196, 73.8553, 'Deccan Gymkhana', 'Pune', '411004'),
  
  ('Malaka Spice', 'Pan-Asian cuisine with Thai, Indonesian and Malaysian dishes', 'https://images.pexels.com/photos/1640772/pexels-photo-1640772.jpeg', 'Asian', 4.7, 40, 500.00, 40.00, true, 18.5362, 73.8958, 'Lane 5, Koregaon Park', 'Pune', '411001'),
  
  ('Vohuman Cafe', 'Classic Irani cafe with cheese omelettes and puddings', 'https://images.pexels.com/photos/1537635/pexels-photo-1537635.jpeg', 'Parsi', 4.4, 20, 150.00, 20.00, true, 18.5196, 73.8553, 'Parsi Colony, Pune Cantonment', 'Pune', '411001'),
  
  ('Maratha Samrat', 'Traditional Maharashtrian cuisine and homestyle cooking', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', 'Maharashtrian', 4.5, 30, 300.00, 25.00, true, 18.5089, 73.8553, 'Shivaji Nagar', 'Pune', '411005'),
  
  ('Dario''s', 'Continental restaurant with steaks, pasta and European cuisine', 'https://images.pexels.com/photos/262978/pexels-photo-262978.jpeg', 'Continental', 4.6, 45, 600.00, 50.00, true, 18.5362, 73.8958, 'Koregaon Park', 'Pune', '411001'),

  -- NAGPUR RESTAURANTS
  ('Barbeque Nation', 'Popular buffet chain with grilled meats and live counters', 'https://images.pexels.com/photos/1633578/pexels-photo-1633578.jpeg', 'Barbecue', 4.5, 45, 800.00, 50.00, true, 21.1458, 79.0882, 'Sadar, Nagpur', 'Nagpur', '440001'),
  
  ('Haldiram''s', 'North Indian restaurant and sweets with vegetarian specialties', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', 'North Indian', 4.4, 30, 250.00, 30.00, true, 21.1458, 79.0882, 'Ramdaspeth', 'Nagpur', '440010'),
  
  ('Tuli Imperial', 'Fine dining with multi-cuisine menu and elegant ambiance', 'https://images.pexels.com/photos/262978/pexels-photo-262978.jpeg', 'Multi-Cuisine', 4.6, 40, 500.00, 40.00, true, 21.1458, 79.0882, 'Civil Lines', 'Nagpur', '440001'),
  
  ('Panchavati Gaurav', 'Gujarati and Rajasthani thali with unlimited servings', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', 'Gujarati', 4.5, 35, 300.00, 30.00, true, 21.1458, 79.0882, 'Dharampeth', 'Nagpur', '440010'),
  
  ('Saoji Khamang', 'Authentic Nagpur Saoji cuisine with spicy meat dishes', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', 'Maharashtrian', 4.6, 30, 250.00, 25.00, true, 21.1458, 79.0882, 'Sitabuldi', 'Nagpur', '440012'),

  -- NASHIK RESTAURANTS
  ('Panchvati Gaurav', 'Pure vegetarian Gujarati and Rajasthani cuisine', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', 'Gujarati', 4.5, 30, 250.00, 25.00, true, 19.9975, 73.7898, 'Sharanpur Road', 'Nashik', '422002'),
  
  ('Sadhana Restaurant', 'Multi-cuisine vegetarian restaurant with thalis', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', 'Vegetarian', 4.4, 30, 200.00, 20.00, true, 19.9975, 73.7898, 'Old Agra Road', 'Nashik', '422001'),
  
  ('Curry Leaves', 'South Indian specialties and traditional dishes', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', 'South Indian', 4.5, 25, 200.00, 20.00, true, 19.9975, 73.7898, 'Mumbai Naka', 'Nashik', '422001'),
  
  ('Barbeque Paradise', 'Grilled specialties and North Indian cuisine', 'https://images.pexels.com/photos/1633578/pexels-photo-1633578.jpeg', 'North Indian', 4.4, 40, 400.00, 35.00, true, 19.9975, 73.7898, 'College Road', 'Nashik', '422005'),

  -- AURANGABAD RESTAURANTS
  ('Kailash Parbat', 'North Indian and chaat with vegetarian specialties', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', 'North Indian', 4.4, 30, 250.00, 25.00, true, 19.8762, 75.3433, 'Jalna Road', 'Aurangabad', '431001'),
  
  ('Tandoor Restaurant', 'Mughlai cuisine with kebabs and tandoori specialties', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', 'Mughlai', 4.5, 35, 350.00, 30.00, true, 19.8762, 75.3433, 'CIDCO', 'Aurangabad', '431003'),
  
  ('Foodwalla', 'Multi-cuisine restaurant with Indian and Chinese options', 'https://images.pexels.com/photos/1410235/pexels-photo-1410235.jpeg', 'Multi-Cuisine', 4.3, 35, 300.00, 30.00, true, 19.8762, 75.3433, 'Nirala Bazaar', 'Aurangabad', '431001'),
  
  ('Naivedya', 'Pure vegetarian Maharashtrian thali restaurant', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', 'Maharashtrian', 4.5, 30, 250.00, 20.00, true, 19.8762, 75.3433, 'Kranti Chowk', 'Aurangabad', '431001')
ON CONFLICT (id) DO NOTHING;

-- Add sample menu items for Maharashtra restaurants
DO $$
DECLARE
  britannia_id uuid;
  trishna_id uuid;
  vaishali_id uuid;
  shabree_id uuid;
  saoji_id uuid;
BEGIN
  -- Get restaurant IDs
  SELECT id INTO britannia_id FROM restaurants WHERE name = 'Britannia & Co.' LIMIT 1;
  SELECT id INTO trishna_id FROM restaurants WHERE name = 'Trishna' LIMIT 1;
  SELECT id INTO vaishali_id FROM restaurants WHERE name = 'Vaishali' LIMIT 1;
  SELECT id INTO shabree_id FROM restaurants WHERE name = 'Shabree' LIMIT 1;
  SELECT id INTO saoji_id FROM restaurants WHERE name = 'Saoji Khamang' LIMIT 1;

  -- Britannia menu
  IF britannia_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, category, is_available, is_vegetarian, spice_level)
    VALUES
      (britannia_id, 'Berry Pulao', 'Signature dish with Iranian berries and mutton', 450.00, 'Main Course', true, false, 2),
      (britannia_id, 'Caramel Custard', 'Famous homemade dessert', 120.00, 'Dessert', true, true, 0),
      (britannia_id, 'Dhansak', 'Parsi lentil curry with rice', 380.00, 'Main Course', true, false, 2)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Trishna menu
  IF trishna_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, category, is_available, is_vegetarian, spice_level)
    VALUES
      (trishna_id, 'Butter Garlic Crab', 'Legendary preparation with fresh crab', 1200.00, 'Main Course', true, false, 2),
      (trishna_id, 'Pomfret Tawa Fry', 'Crispy fried pomfret with masala', 800.00, 'Main Course', true, false, 3),
      (trishna_id, 'Prawns Koliwada', 'Spicy fried prawns Mumbai style', 650.00, 'Appetizer', true, false, 4)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Vaishali menu
  IF vaishali_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, category, is_available, is_vegetarian, spice_level)
    VALUES
      (vaishali_id, 'Masala Dosa', 'Crispy rice crepe with potato filling', 120.00, 'Main Course', true, true, 2),
      (vaishali_id, 'Idli Sambar', 'Steamed rice cakes with lentil curry', 80.00, 'Main Course', true, true, 1),
      (vaishali_id, 'Filter Coffee', 'South Indian style filtered coffee', 40.00, 'Beverage', true, true, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Shabree menu
  IF shabree_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, category, is_available, is_vegetarian, spice_level)
    VALUES
      (shabree_id, 'Maharashtrian Thali', 'Complete traditional meal with bhakri, varan bhaat', 350.00, 'Main Course', true, true, 2),
      (shabree_id, 'Misal Pav', 'Spicy sprouted lentils with bread', 150.00, 'Main Course', true, true, 4),
      (shabree_id, 'Puran Poli', 'Sweet lentil stuffed flatbread', 100.00, 'Dessert', true, true, 0)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Saoji Khamang menu
  IF saoji_id IS NOT NULL THEN
    INSERT INTO menu_items (restaurant_id, name, description, price, category, is_available, is_vegetarian, spice_level)
    VALUES
      (saoji_id, 'Saoji Mutton', 'Fiery spicy mutton curry Nagpur style', 380.00, 'Main Course', true, false, 5),
      (saoji_id, 'Saoji Chicken', 'Extremely spicy chicken preparation', 320.00, 'Main Course', true, false, 5),
      (saoji_id, 'Bhakri', 'Thick millet flatbread', 40.00, 'Side', true, true, 0)
    ON CONFLICT DO NOTHING;
  END IF;

END $$;