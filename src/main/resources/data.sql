CREATE TABLE IF NOT EXISTS crops (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    season VARCHAR(50),
    sowing VARCHAR(255),
    water VARCHAR(255),
    fertilizer VARCHAR(255),
    harvesting VARCHAR(255),
    description TEXT,
    image VARCHAR(255)
);


-- KHARIF CROPS
INSERT INTO crops (name, season, sowing, water, fertilizer, harvesting, description, image) VALUES
('Rice (Paddy)', 'Kharif', 'June–July', 'Needs standing water 2–4 inches', 'Urea, DAP, Potash', 'November–December', 'Major Kharif crop grown in Maharashtra. Requires heavy water and clayey soil.', '/images/rice.png'),
('Jowar (Sorghum)', 'Kharif', 'June–July', 'Low to moderate water', 'DAP + Nitrogen', 'October–November', 'Drought-tolerant cereal crop widely grown in Maharashtra.', '/images/jowar.png'),
('Bajra (Pearl Millet)', 'Kharif', 'June–July', 'Very low water requirement', 'NPK 40:20:00', 'September–October', 'Highly drought-resistant crop suitable for dry regions.', '/images/bajra.png'),
('Maize (Corn)', 'Kharif', 'June–July', 'Moderate water', 'Urea, DAP, Zinc', 'September–October', 'Fast-growing crop used for grain, fodder and industry.', '/images/maize.png'),
('Tur (Pigeon Pea)', 'Kharif', 'June', 'Low water requirement', 'NPK + organic manure', 'January–February', 'Important pulse crop used for dal and intercropping.', '/images/tur.png'),
('Moong (Green Gram)', 'Kharif', 'June–July', 'Low water', 'Phosphorus-rich fertilizer', 'September–October', 'Short-duration pulse crop rich in protein.', '/images/moong.png'),
('Urad (Black Gram)', 'Kharif', 'June–July', 'Low water', 'DAP + Potash', 'September–October', 'Important kharif pulse used in Indian dishes.', '/images/urad.png'),
('Soybean', 'Kharif', 'June', 'Moderate water, no waterlogging', 'Phosphorus + Potash', 'October', 'Major oilseed crop widely grown in Vidarbha & Marathwada.', '/images/soybean.png'),
('Groundnut (Peanut)', 'Kharif', 'June–July', 'Moderate water', 'Gypsum + Phosphorus', 'October–November', 'Oilseed crop grown in sandy loam soils.', '/images/groundnut.png'),
('Cotton', 'Kharif', 'June', 'Moderate water', 'NPK + Micronutrients', 'November–January', 'Cash crop mainly grown in Vidarbha region.', '/images/cotton.png'),
('Sugarcane', 'Kharif', 'June–July', 'High water requirement', 'Heavy nitrogen + organic manure', '12–18 months', 'Major commercial crop requiring fertile soil and irrigation.', '/images/sugarcane.png'),
('Sesame (Til)', 'Kharif', 'June–July', 'Very low water', 'Nitrogen-based fertilizers', 'September–October', 'Oilseed crop tolerant to drought.', '/images/sesame.png'),
('Castor', 'Kharif', 'June–July', 'Low water', 'FYM + Nitrogen', 'Dec–Jan', 'Oilseed crop grown in dry areas.', '/images/castor.png'),
('Sunflower', 'Kharif', 'June–July', 'Moderate water', 'NPK + Sulphur', 'October–November', 'Oilseed crop rich in healthy fats.', '/images/sunflower.png'),
('Niger Seed (Ramtil)', 'Kharif', 'June–July', 'Low water', 'Minimal fertilizer needed', 'October–November', 'Minor oilseed crop grown in hilly regions.', '/images/niger.png');

-- RABI CROPS
INSERT INTO crops (name, season, sowing, water, fertilizer, harvesting, description, image) VALUES
('Wheat', 'Rabi', 'November', 'Water every 10–12 days', 'NPK 120:60:40', 'March–April', 'Major winter food crop of Maharashtra.', '/images/wheat.png'),
('Jowar (Rabi)', 'Rabi', 'October–November', 'Low water requirement', 'Nitrogen fertilizer', 'February–March', 'Winter sorghum variety grown in dry areas.', '/images/jowar_rabi.png'),
('Gram (Chana)', 'Rabi', 'November', 'Low water requirement', 'DAP + compost', 'March–April', 'Popular pulse crop of winter season.', '/images/chana.png'),
('Mustard', 'Rabi', 'October–November', 'Water every 12–15 days', 'NPK + Sulfur', 'February–March', 'Oilseed crop grown in winter.', '/images/mustard.png'),
('Safflower (Kardi)', 'Rabi', 'October', 'Low water', 'NPK 20:20:20', 'March–April', 'Oilseed crop resistant to dry conditions.', '/images/safflower.png'),
('Barley', 'Rabi', 'November', 'Moderate water', 'NPK balanced', 'March–April', 'Winter cereal crop grown for fodder and food.', '/images/barley.png'),
('Linseed', 'Rabi', 'November', 'Low water', 'FYM + phosphorus', 'March', 'Oilseed crop with medicinal value.', '/images/linseed.png'),
('Onion', 'Rabi/Kharif', 'November–December', 'Water every 7–8 days', 'NPK + Sulfur', 'March–April', 'Major vegetable crop of Nashik region.', '/images/onion.png'),
('Garlic', 'Rabi', 'November', 'Water lightly', 'FYM + NPK', 'March', 'Widely grown winter vegetable.', '/images/garlic.png'),
('Peas', 'Rabi', 'October–November', 'Moderate water', 'DAP + compost', 'February–March', 'Cool-season pulse crop.', '/images/peas.png'),
('Carrot', 'Rabi', 'November', 'Irrigate every 6 days', 'Organic manure', 'March', 'Root vegetable rich in Vitamin A.', '/images/carrot.png'),
('Potato', 'Rabi', 'November', 'Water every 10 days', 'NPK 75:50:25', 'March–April', 'Tubular crop grown in cool season.', '/images/potato.png');

-- ZAID / SUMMER CROPS
INSERT INTO crops (name, season, sowing, water, fertilizer, harvesting, description, image) VALUES
('Watermelon', 'Summer', 'February–March', 'Light irrigation every 7 days', 'Organic manure + potash', 'May–June', 'Summer fruit crop grown widely in Maharashtra.', '/images/watermelon.png'),
('Muskmelon', 'Summer', 'February–March', 'Moderate water', 'NPK + compost', 'May–June', 'Sweet melon grown for summer markets.', '/images/muskmelon.png'),
('Cucumber', 'Summer', 'February', 'Water every 4–5 days', 'NPK + FYM', 'April–May', 'Popular vegetable crop for salads.', '/images/cucumber.png'),
('Pumpkin', 'Summer', 'March', 'Moderate water', 'Compost + NPK', 'June–July', 'Gourd crop grown for vegetables.', '/images/pumpkin.png'),
('Bitter Gourd', 'Summer', 'March–April', 'Water every 4–5 days', 'Organic + NPK', 'June–July', 'Bitter vegetable with medicinal value.', '/images/bittergourd.png'),
('Ridge Gourd', 'Summer', 'March', 'Moderate water', 'Organic manure', 'June–July', 'Gourd crop used in cooking.', '/images/ridgegourd.png'),
('Sponge Gourd', 'Summer', 'March', 'Moderate water', 'NPK + compost', 'June–July', 'Vegetable crop with soft flesh.', '/images/spongegourd.png');

-- VEGETABLE CROPS
INSERT INTO crops (name, season, sowing, water, fertilizer, harvesting, description, image) VALUES
('Tomato', 'Rabi/Kharif', 'Transplant seedlings', 'Water every 5–6 days', 'NPK + Calcium', '70–80 days', 'Widely cultivated vegetable crop.', '/images/tomato.png'),
('Brinjal (Eggplant)', 'All season', 'Transplant seedlings', 'Medium irrigation', 'NPK + FYM', '70–80 days', 'Popular vegetable in Maharashtra.', '/images/brinjal.png'),
('Okra (Ladyfinger)', 'Kharif/Summer', 'Direct sowing', 'Water every 4–5 days', 'Light fertilizer', '50–60 days', 'Used in curries and stir fry.', '/images/okra.png'),
('Cabbage', 'Rabi', 'Transplant seedlings', 'Water every 6 days', 'NPK + Boron', '80–90 days', 'Leafy vegetable crop.', '/images/cabbage.png'),
('Cauliflower', 'Rabi', 'Transplant seedlings', 'Water every 7 days', 'NPK + Boron', '80 days', 'Cool-season vegetable crop.', '/images/cauliflower.png'),
('Spinach', 'All season', 'Direct sowing', 'Water every 3–4 days', 'Low fertilizer', '30 days', 'Leafy green vegetable.', '/images/spinach.png'),
('Green Chili', 'Rabi/Kharif', 'Transplant seedlings', 'Moderate water', 'NPK + FYM', '70 days', 'Spicy vegetable used in cooking.', '/images/greenchili.png'),
('Bottle Gourd', 'All season', 'Direct sowing', 'Moderate water', 'Organic + NPK', '60–70 days', 'Gourd crop grown widely.', '/images/bottlegourd.png'),
('Beans', 'Rabi/Summer', 'Direct sowing', 'Moderate water', 'Organic fertilizer', '60 days', 'Legume vegetable crop.', '/images/beans.png'),
('Fenugreek (Methi)', 'All season', 'Direct sowing', 'Water every 3–4 days', 'Low fertilizer', '30–35 days', 'Leafy herb crop.', '/images/fenugreek.png');

-- FRUIT CROPS
INSERT INTO crops (name, season, sowing, water, fertilizer, harvesting, description, image) VALUES
('Mango', 'Summer', 'Plant grafted seedlings', 'Water once every 15–20 days', 'Organic manure yearly', 'April–June', 'Famous Alphonso mango of Maharashtra.', '/images/mango.png'),
('Banana', 'All season', 'Plant with 6x6 ft spacing', 'Requires heavy irrigation', 'Urea + Potash', '12 months', 'Leading fruit crop in Maharashtra.', '/images/banana.png'),
('Grapes', 'Rabi/Summer', 'Plant on trellis', 'Water every 7 days', 'Organic manure + Potash', 'March–April', 'Nashik famous for grapes.', '/images/grapes.png'),
('Pomegranate', 'All season', 'Plant with drip irrigation', 'Water every 10 days', 'NPK + micronutrients', '8 months', 'Solapur famous for Pomegranate.', '/images/pomegranate.png'),
('Guava', 'All season', 'Plant in pits with manure', 'Water every 10–15 days', 'Low fertilizer need', 'Twice yearly', 'Common orchard fruit.', '/images/guava.png'),
('Papaya', 'All season', 'Direct sowing; well-drained soil', 'Regular water every 6 days', 'Organic manure', '9–11 months', 'Fast-growing fruit crop.', '/images/papaya.png'),
('Sapota (Chikoo)', 'All season', 'Plant with 8x8 spacing', 'Water every 15 days', 'NPK yearly', 'Year-round', 'Popular sweet fruit crop.', '/images/chikoo.png'),
('Lemon', 'All season', 'Plant grafted seedlings', 'Moderate irrigation', 'Urea + Potash', '6 months', 'Used for juice & pickles.', '/images/lemon.png');
