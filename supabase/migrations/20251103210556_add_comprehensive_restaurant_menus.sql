/*
  # Add Comprehensive Restaurant Menus for Maharashtra

  This migration adds detailed menu items with prices in Indian Rupees (₹) for all restaurants across Maharashtra cities.
  
  ## Restaurants Covered:
  
  ### Aurangabad (4 restaurants):
  1. Foodwalla - Multi-Cuisine (10 items)
  2. Kailash Parbat - North Indian (12 items)
  3. Naivedya - Maharashtrian (10 items)
  4. Tandoor Restaurant - Mughlai (12 items)
  
  ### Nagpur (4 restaurants):
  1. Barbeque Nation - Barbecue (15 items)
  2. Haldiram's - North Indian (12 items)
  3. Panchavati Gaurav - Gujarati (10 items)
  4. Tuli Imperial - Multi-Cuisine (12 items)
  
  ### Nashik (4 restaurants):
  1. Barbeque Paradise - North Indian (12 items)
  2. Curry Leaves - South Indian (12 items)
  3. Panchvati Gaurav - Gujarati (10 items)
  4. Sadhana Restaurant - Vegetarian (10 items)
  
  ### Pune (6 restaurants):
  1. German Bakery - Bakery (12 items)
  2. Kayani Bakery - Bakery (10 items)
  3. Malaka Spice - Asian (12 items)
  4. Maratha Samrat - Maharashtrian (12 items)
  5. Sujata Mastani - Desserts (8 items)
  6. Vohuman Cafe - Parsi (10 items)
  
  ## Total: 18 restaurants, 200+ menu items
  
  All prices are in Indian Rupees (₹)
*/

-- AURANGABAD RESTAURANTS

-- Foodwalla (Multi-Cuisine)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Chicken Biryani', 'Fragrant basmati rice with tender chicken pieces', 280, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Paneer Tikka Masala', 'Grilled cottage cheese in creamy tomato gravy', 250, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Veg Hakka Noodles', 'Stir-fried noodles with fresh vegetables', 180, 'Main Course', 'https://images.pexels.com/photos/1907244/pexels-photo-1907244.jpeg', true),
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Chicken Tandoori', 'Whole chicken marinated and grilled in tandoor', 350, 'Starters', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', true),
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Dal Makhani', 'Creamy black lentils slow-cooked overnight', 200, 'Main Course', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Garlic Naan', 'Soft bread topped with garlic and butter', 60, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Chicken Fried Rice', 'Wok-tossed rice with chicken and vegetables', 220, 'Main Course', 'https://images.pexels.com/photos/2347311/pexels-photo-2347311.jpeg', true),
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Veg Spring Rolls', 'Crispy rolls filled with mixed vegetables', 140, 'Starters', 'https://images.pexels.com/photos/4753892/pexels-photo-4753892.jpeg', true),
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Gulab Jamun', 'Traditional sweet dumplings in sugar syrup', 80, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('0e451b3c-5d92-4616-bb02-34f1a2b2c4b8', 'Fresh Lime Soda', 'Refreshing lime drink with soda', 50, 'Beverages', 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg', true);

-- Kailash Parbat (North Indian)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Pav Bhaji', 'Mumbai-style mashed vegetables with butter', 160, 'Main Course', 'https://images.pexels.com/photos/5848858/pexels-photo-5848858.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Chole Bhature', 'Spicy chickpeas with fluffy fried bread', 180, 'Main Course', 'https://images.pexels.com/photos/4753893/pexels-photo-4753893.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Paneer Butter Masala', 'Cottage cheese in rich creamy tomato gravy', 280, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Aloo Tikki Chaat', 'Crispy potato patties with chutneys and yogurt', 120, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Rajma Chawal', 'Kidney beans curry served with steamed rice', 200, 'Main Course', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Samosa Chaat', 'Crispy samosas topped with chickpeas and chutneys', 100, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Palak Paneer', 'Cottage cheese cubes in spinach gravy', 260, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Butter Naan', 'Soft leavened bread brushed with butter', 50, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Dahi Puri', 'Crispy puris filled with yogurt and chutneys', 110, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Ras Malai', 'Soft cheese patties in sweetened milk', 120, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Masala Chai', 'Traditional Indian spiced tea', 40, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true),
('387fe81f-af1b-44b4-a5de-4401fafb2f1f', 'Mango Lassi', 'Sweet yogurt drink with mango pulp', 90, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- Naivedya (Maharashtrian)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Misal Pav', 'Spicy sprout curry served with bread', 140, 'Main Course', 'https://images.pexels.com/photos/5848858/pexels-photo-5848858.jpeg', true),
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Puran Poli', 'Sweet flatbread stuffed with lentil filling', 120, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Vada Pav', 'Potato fritter in a bread bun with chutneys', 50, 'Starters', 'https://images.pexels.com/photos/5848858/pexels-photo-5848858.jpeg', true),
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Batata Vada', 'Deep-fried potato dumplings', 80, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Bharli Vangi', 'Stuffed baby eggplants in peanut-coconut gravy', 200, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Kolhapuri Chicken', 'Spicy chicken curry from Kolhapur region', 280, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Zunka Bhakar', 'Chickpea flour curry with millet bread', 150, 'Main Course', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Sabudana Khichdi', 'Sago pearls stir-fried with peanuts', 130, 'Main Course', 'https://images.pexels.com/photos/5848858/pexels-photo-5848858.jpeg', true),
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Sol Kadhi', 'Refreshing coconut and kokum drink', 60, 'Beverages', 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg', true),
('a18e72c0-275a-4563-ada1-db21baf866e6', 'Shrikhand', 'Sweetened strained yogurt with saffron', 100, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true);

-- Tandoor Restaurant (Mughlai)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Chicken Mughlai', 'Chicken in rich creamy almond gravy', 320, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Mutton Rogan Josh', 'Tender mutton in aromatic Kashmiri gravy', 380, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Chicken Seekh Kebab', 'Minced chicken grilled on skewers', 280, 'Starters', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Mutton Biryani', 'Aromatic rice with tender mutton pieces', 350, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Tandoori Prawns', 'Jumbo prawns marinated and grilled', 450, 'Starters', 'https://images.pexels.com/photos/725992/pexels-photo-725992.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Shahi Paneer', 'Cottage cheese in royal cashew gravy', 280, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Chicken Malai Tikka', 'Creamy chicken tikka with cashew paste', 300, 'Starters', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Roomali Roti', 'Thin handkerchief bread from tandoor', 40, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Nihari', 'Slow-cooked mutton stew', 340, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Kulfi Falooda', 'Traditional ice cream with vermicelli', 110, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Firni', 'Rice pudding flavored with cardamom', 90, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('2d2f2d82-55ed-4ab8-b13d-5dd4697193d8', 'Kahwa', 'Traditional Kashmiri green tea', 70, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- NAGPUR RESTAURANTS

-- Barbeque Nation (Barbecue)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'BBQ Chicken Wings', 'Grilled chicken wings with BBQ sauce', 280, 'Starters', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Grilled Fish Tikka', 'Marinated fish grilled to perfection', 320, 'Starters', 'https://images.pexels.com/photos/725992/pexels-photo-725992.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Mutton Seekh Kebab', 'Minced mutton kebabs on skewers', 340, 'Starters', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Paneer Tikka', 'Grilled cottage cheese with spices', 240, 'Starters', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Grilled Prawns', 'Jumbo prawns with garlic butter', 420, 'Starters', 'https://images.pexels.com/photos/725992/pexels-photo-725992.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Tandoori Mushrooms', 'Stuffed mushrooms grilled in tandoor', 220, 'Starters', 'https://images.pexels.com/photos/4753892/pexels-photo-4753892.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Chicken Biryani', 'Hyderabadi style chicken biryani', 320, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Mutton Curry', 'Spicy mutton curry with Indian spices', 380, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Veg Biryani', 'Aromatic rice with mixed vegetables', 260, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Dal Tadka', 'Yellow lentils tempered with spices', 180, 'Main Course', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Naan Basket', 'Assorted Indian breads', 120, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Ice Cream Sundae', 'Assorted ice cream with toppings', 140, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Fresh Fruit Platter', 'Seasonal fresh fruits', 180, 'Desserts', 'https://images.pexels.com/photos/1132047/pexels-photo-1132047.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Soft Drinks', 'Assorted cold beverages', 60, 'Beverages', 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg', true),
('367a0903-c38a-4e3a-8377-04a6fc6a3a51', 'Mocktails', 'Fresh fruit mocktails', 120, 'Beverages', 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg', true);

-- Haldiram's (North Indian)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Samosa Plate', 'Crispy samosas with mint chutney', 80, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Raj Kachori', 'Large crispy puri filled with yogurt and chutneys', 140, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Chole Bhature', 'Spicy chickpeas with fried bread', 180, 'Main Course', 'https://images.pexels.com/photos/4753893/pexels-photo-4753893.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Pav Bhaji', 'Mixed vegetable curry with buttered bread', 150, 'Main Course', 'https://images.pexels.com/photos/5848858/pexels-photo-5848858.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Paneer Tikka Roll', 'Grilled paneer wrapped in paratha', 160, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Veg Thali', 'Complete meal with curries, dal, rice, bread', 250, 'Main Course', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Dal Makhani', 'Creamy black lentils', 200, 'Main Course', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Aloo Paratha', 'Potato-stuffed flatbread with butter', 100, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Papdi Chaat', 'Crispy wafers with chickpeas and chutneys', 100, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Gulab Jamun', 'Sweet milk dumplings in syrup', 70, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Lassi', 'Sweetened yogurt drink', 80, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true),
('3dd6f99f-6560-4043-b89c-28ad28efa5dd', 'Masala Doodh', 'Spiced milk beverage', 60, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- Panchavati Gaurav Nagpur (Gujarati)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Gujarati Thali', 'Complete Gujarati meal with multiple dishes', 300, 'Main Course', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', true),
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Dhokla', 'Steamed fermented gram flour cake', 100, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Khandvi', 'Rolled gram flour snack with mustard', 120, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Undhiyu', 'Mixed vegetable specialty from Gujarat', 220, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Dal Dhokli', 'Wheat flour dumplings in lentil curry', 180, 'Main Course', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Kadhi', 'Yogurt-based curry with pakoras', 150, 'Main Course', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Thepla', 'Spiced flatbread with fenugreek', 80, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Fafda Jalebi', 'Crispy snack with sweet jalebi', 130, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Shrikhand Puri', 'Sweetened yogurt with fried bread', 140, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('e5ee3877-1d59-4c22-96c2-7993b1a2cc69', 'Chaas', 'Spiced buttermilk', 50, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- Tuli Imperial (Multi-Cuisine)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Chicken Tikka', 'Grilled chicken pieces with spices', 280, 'Starters', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Veg Manchurian', 'Vegetable balls in Indo-Chinese sauce', 190, 'Starters', 'https://images.pexels.com/photos/4753892/pexels-photo-4753892.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Butter Chicken', 'Chicken in rich tomato-butter gravy', 320, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Fish Curry', 'Traditional fish curry with coconut', 340, 'Main Course', 'https://images.pexels.com/photos/725992/pexels-photo-725992.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Veg Kolhapuri', 'Spicy mixed vegetable curry', 230, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Chicken Schezwan Noodles', 'Spicy noodles with chicken', 250, 'Main Course', 'https://images.pexels.com/photos/1907244/pexels-photo-1907244.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Paneer Chilli', 'Indo-Chinese style cottage cheese', 240, 'Starters', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Veg Fried Rice', 'Stir-fried rice with vegetables', 180, 'Main Course', 'https://images.pexels.com/photos/2347311/pexels-photo-2347311.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Garlic Bread', 'Toasted bread with garlic butter', 120, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Chocolate Brownie', 'Warm brownie with ice cream', 150, 'Desserts', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Fresh Lime Water', 'Refreshing lime juice', 60, 'Beverages', 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg', true),
('33eec9b9-a8a4-4765-a2df-b41a1d401a1b', 'Cold Coffee', 'Iced coffee with ice cream', 110, 'Beverages', 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg', true);

-- NASHIK RESTAURANTS

-- Barbeque Paradise (North Indian)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Tandoori Chicken Full', 'Whole chicken marinated in yogurt and spices', 380, 'Starters', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Paneer Tikka', 'Grilled cottage cheese cubes', 250, 'Starters', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Chicken Biryani', 'Aromatic rice with tender chicken', 290, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Mutton Curry', 'Spicy mutton curry', 350, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Dal Makhani', 'Creamy black lentils', 210, 'Main Course', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Paneer Butter Masala', 'Cottage cheese in tomato gravy', 270, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Chicken Seekh Kebab', 'Minced chicken on skewers', 260, 'Starters', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Butter Naan', 'Soft bread with butter', 50, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Garlic Naan', 'Bread topped with garlic', 60, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Veg Pulao', 'Fragrant rice with vegetables', 180, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Rasgulla', 'Soft cheese balls in sugar syrup', 80, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('f076fdef-7bcb-433e-9d55-776b722209e8', 'Lassi Sweet', 'Sweet yogurt drink', 70, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- Curry Leaves (South Indian)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Masala Dosa', 'Crispy rice crepe with spiced potato filling', 120, 'Main Course', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Idli Sambar', 'Steamed rice cakes with lentil soup', 80, 'Main Course', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Medu Vada', 'Crispy lentil donuts', 90, 'Starters', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Rava Dosa', 'Crispy semolina crepe', 110, 'Main Course', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Upma', 'Semolina porridge with vegetables', 90, 'Main Course', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Pongal', 'Rice and lentil comfort food', 100, 'Main Course', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Uttapam', 'Thick rice pancake with toppings', 120, 'Main Course', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Curd Rice', 'Cooled rice mixed with yogurt', 80, 'Main Course', 'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Rasam', 'Tangy tomato-tamarind soup', 60, 'Starters', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Payasam', 'Sweet rice pudding with nuts', 90, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Filter Coffee', 'Traditional South Indian coffee', 50, 'Beverages', 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg', true),
('7e239dd8-c9fa-46fd-906e-39234918ae1c', 'Masala Chai', 'Spiced tea', 40, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- Panchvati Gaurav Nashik (Gujarati)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Gujarati Thali', 'Complete Gujarati meal platter', 280, 'Main Course', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', true),
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Dhokla Plate', 'Steamed gram flour cake', 100, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Khandvi', 'Rolled savory snack', 110, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Undhiyu', 'Mixed vegetable curry', 200, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Dal Dhokli', 'Wheat dumplings in lentil curry', 170, 'Main Course', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Kadhi Khichdi', 'Yogurt curry with rice and lentils', 160, 'Main Course', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Thepla', 'Spiced flatbread', 70, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Fafda', 'Crispy gram flour snack', 100, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Mohanthal', 'Sweet gram flour fudge', 120, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('59c32bfe-b03b-444d-b189-cc210e2288dd', 'Chaas', 'Spiced buttermilk', 50, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- Sadhana Restaurant (Vegetarian)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Paneer Tikka', 'Grilled cottage cheese', 230, 'Starters', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Veg Pakora', 'Assorted vegetable fritters', 110, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true),
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Paneer Butter Masala', 'Cottage cheese in creamy gravy', 250, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Mixed Veg Curry', 'Assorted vegetables in curry', 190, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Dal Fry', 'Tempered yellow lentils', 160, 'Main Course', 'https://images.pexels.com/photos/5848861/pexels-photo-5848861.jpeg', true),
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Veg Biryani', 'Fragrant rice with vegetables', 240, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Roti', 'Whole wheat flatbread', 30, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Jeera Rice', 'Cumin-flavored rice', 140, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Gulab Jamun', 'Sweet milk dumplings', 70, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('7ae676b3-7bbb-458c-b15e-c0ccd3c831ed', 'Masala Chaas', 'Spiced buttermilk', 50, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- PUNE RESTAURANTS

-- German Bakery (Bakery)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Croissant', 'Buttery flaky French pastry', 120, 'Breads', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Blueberry Muffin', 'Moist muffin with fresh blueberries', 130, 'Desserts', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Chocolate Cake Slice', 'Rich chocolate layer cake', 180, 'Desserts', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Cheese Sandwich', 'Grilled sandwich with cheese', 140, 'Main Course', 'https://images.pexels.com/photos/1647163/pexels-photo-1647163.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Veggie Bagel', 'Toasted bagel with vegetables', 160, 'Main Course', 'https://images.pexels.com/photos/1647163/pexels-photo-1647163.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Banana Bread', 'Homemade banana loaf', 110, 'Desserts', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Garlic Bread', 'Toasted bread with garlic butter', 100, 'Breads', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Apple Pie', 'Classic apple pie slice', 150, 'Desserts', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Cappuccino', 'Espresso with steamed milk foam', 120, 'Beverages', 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Fresh Orange Juice', 'Freshly squeezed orange juice', 100, 'Beverages', 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Hot Chocolate', 'Rich chocolate milk drink', 110, 'Beverages', 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg', true),
('54c92871-34b1-4f64-80ef-ec13e0407227', 'Fruit Smoothie', 'Blend of fresh fruits', 140, 'Beverages', 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg', true);

-- Kayani Bakery (Bakery)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('90480fa0-0403-41c3-a195-d07025908c72', 'Shrewsbury Biscuits', 'Traditional buttery cookies', 200, 'Desserts', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('90480fa0-0403-41c3-a195-d07025908c72', 'Mawa Cake', 'Rich milk solid cake', 150, 'Desserts', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', true),
('90480fa0-0403-41c3-a195-d07025908c72', 'Fruit Biscuits', 'Cookies with tutti frutti', 180, 'Desserts', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('90480fa0-0403-41c3-a195-d07025908c72', 'Khari Biscuit', 'Crispy puff pastry biscuits', 80, 'Breads', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('90480fa0-0403-41c3-a195-d07025908c72', 'Chicken Puff', 'Flaky pastry with chicken filling', 100, 'Starters', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('90480fa0-0403-41c3-a195-d07025908c72', 'Veg Puff', 'Flaky pastry with vegetable filling', 80, 'Starters', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('90480fa0-0403-41c3-a195-d07025908c72', 'Bread Pudding', 'Classic bread pudding dessert', 120, 'Desserts', 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg', true),
('90480fa0-0403-41c3-a195-d07025908c72', 'Jam Tart', 'Sweet tart with fruit jam', 90, 'Desserts', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('90480fa0-0403-41c3-a195-d07025908c72', 'Butter Biscuits', 'Simple buttery biscuits', 150, 'Desserts', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('90480fa0-0403-41c3-a195-d07025908c72', 'Irani Chai', 'Traditional Parsi tea', 40, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- Malaka Spice (Asian)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Thai Green Curry', 'Coconut-based curry with vegetables', 320, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Pad Thai Noodles', 'Classic Thai stir-fried noodles', 280, 'Main Course', 'https://images.pexels.com/photos/1907244/pexels-photo-1907244.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Vietnamese Spring Rolls', 'Fresh rice paper rolls', 240, 'Starters', 'https://images.pexels.com/photos/4753892/pexels-photo-4753892.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Malaysian Laksa', 'Spicy coconut noodle soup', 300, 'Main Course', 'https://images.pexels.com/photos/1907244/pexels-photo-1907244.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Chicken Satay', 'Grilled chicken skewers with peanut sauce', 260, 'Starters', 'https://images.pexels.com/photos/5410400/pexels-photo-5410400.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Burmese Khao Suey', 'Coconut noodle curry', 310, 'Main Course', 'https://images.pexels.com/photos/1907244/pexels-photo-1907244.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Asian Greens', 'Stir-fried Asian vegetables', 220, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Jasmine Rice', 'Fragrant steamed rice', 100, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Prawn Tempura', 'Crispy battered prawns', 380, 'Starters', 'https://images.pexels.com/photos/725992/pexels-photo-725992.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Mango Sticky Rice', 'Sweet rice with mango', 180, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Thai Iced Tea', 'Sweet Thai tea with milk', 110, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true),
('eff40cd1-db8d-4e48-acd7-ffad80e37213', 'Lemongrass Tea', 'Refreshing herbal tea', 90, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);

-- Maratha Samrat (Maharashtrian)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Misal Pav', 'Spicy sprout curry with bread', 150, 'Main Course', 'https://images.pexels.com/photos/5848858/pexels-photo-5848858.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Puran Poli', 'Sweet lentil-stuffed flatbread', 130, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Kolhapuri Mutton', 'Spicy mutton from Kolhapur', 350, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Bombil Fry', 'Crispy fried Bombay duck fish', 280, 'Starters', 'https://images.pexels.com/photos/725992/pexels-photo-725992.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Bharli Vangi', 'Stuffed eggplant curry', 210, 'Main Course', 'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Vada Pav', 'Mumbai-style potato burger', 50, 'Starters', 'https://images.pexels.com/photos/5848858/pexels-photo-5848858.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Zunka Bhakar', 'Chickpea flour curry with millet bread', 160, 'Main Course', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Pithla Bhakri', 'Gram flour curry with millet bread', 140, 'Main Course', 'https://images.pexels.com/photos/6419718/pexels-photo-6419718.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Modak', 'Sweet steamed dumplings', 100, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Solkadhi', 'Coconut-kokum digestive drink', 60, 'Beverages', 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Aamras Puri', 'Mango pulp with fried bread', 180, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('73932299-4f32-4316-bc32-c4be62e43ee2', 'Kothimbir Vadi', 'Coriander savory cake', 120, 'Starters', 'https://images.pexels.com/photos/5848870/pexels-photo-5848870.jpeg', true);

-- Sujata Mastani (Desserts)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('2b1263b3-d543-4efe-b744-2e7974932dbf', 'Mango Mastani', 'Thick mango milkshake with ice cream', 180, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('2b1263b3-d543-4efe-b744-2e7974932dbf', 'Chocolate Mastani', 'Thick chocolate milkshake with ice cream', 170, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('2b1263b3-d543-4efe-b744-2e7974932dbf', 'Strawberry Mastani', 'Thick strawberry shake with ice cream', 180, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('2b1263b3-d543-4efe-b744-2e7974932dbf', 'Sitafal Mastani', 'Custard apple thick shake', 200, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('2b1263b3-d543-4efe-b744-2e7974932dbf', 'Kesar Pista Mastani', 'Saffron pistachio thick shake', 190, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('2b1263b3-d543-4efe-b744-2e7974932dbf', 'Butterscotch Mastani', 'Butterscotch thick shake', 180, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('2b1263b3-d543-4efe-b744-2e7974932dbf', 'Mix Fruit Mastani', 'Mixed fruits thick shake', 190, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('2b1263b3-d543-4efe-b744-2e7974932dbf', 'Cold Coffee', 'Iced coffee with ice cream', 130, 'Beverages', 'https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg', true);

-- Vohuman Cafe (Parsi)
INSERT INTO menu_items (restaurant_id, name, description, price, category, image_url, is_available) VALUES
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Bun Maska', 'Butter-soaked soft bun', 80, 'Breads', 'https://images.pexels.com/photos/2135677/pexels-photo-2135677.jpeg', true),
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Cheese Omelette', 'Fluffy cheese omelette', 120, 'Main Course', 'https://images.pexels.com/photos/1647163/pexels-photo-1647163.jpeg', true),
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Kheema Pav', 'Minced meat with bread', 180, 'Main Course', 'https://images.pexels.com/photos/5848858/pexels-photo-5848858.jpeg', true),
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Chicken Berry Pulao', 'Sweet and savory chicken rice', 250, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Mutton Cutlet', 'Crispy mutton patties', 200, 'Starters', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Akuri', 'Spiced scrambled eggs', 130, 'Main Course', 'https://images.pexels.com/photos/1647163/pexels-photo-1647163.jpeg', true),
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Sali Boti', 'Mutton curry with potato sticks', 280, 'Main Course', 'https://images.pexels.com/photos/2955819/pexels-photo-2955819.jpeg', true),
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Caramel Custard', 'Classic egg custard', 100, 'Desserts', 'https://images.pexels.com/photos/5848427/pexels-photo-5848427.jpeg', true),
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Raspberry Soda', 'Flavored carbonated drink', 60, 'Beverages', 'https://images.pexels.com/photos/96974/pexels-photo-96974.jpeg', true),
('ffb386f4-6d81-41d6-a56e-a84b2128f654', 'Irani Chai', 'Traditional strong tea', 40, 'Beverages', 'https://images.pexels.com/photos/1638280/pexels-photo-1638280.jpeg', true);
