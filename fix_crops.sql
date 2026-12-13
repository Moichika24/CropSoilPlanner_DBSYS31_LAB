-- Run once on users_db (phpMyAdmin > SQL). Safe to re-run.
USE users_db;

-- 1. Make sure the base plant families exist (the crop form picks from these)
INSERT IGNORE INTO plant_families (id, name, description) VALUES
 (1,'Poaceae (Grasses/Cereals)','Rice, corn, wheat, sorghum'),
 (2,'Fabaceae (Legumes)','Beans, peanuts, peas; fix nitrogen in the soil'),
 (3,'Solanaceae (Nightshades)','Tomato, eggplant, pepper, potato'),
 (4,'Brassicaceae (Cabbage family)','Cabbage, broccoli, mustard, radish'),
 (5,'Cucurbitaceae (Gourds)','Squash, cucumber, melon, ampalaya'),
 (6,'Amaranthaceae','Spinach, beet, chard'),
 (7,'Apiaceae (Umbellifers)','Carrot, celery, parsley'),
 (8,'Amaryllidaceae (Alliums)','Onion, garlic, leek'),
 (9,'Convolvulaceae','Sweet potato, kangkong'),
 (10,'Araceae / Root crops','Taro (gabi)');

-- 2. Crop type must be one of the dropdown values; fix blanks / odd values
UPDATE crops SET crop_type = 'Cereal'    WHERE (crop_type IS NULL OR crop_type = '') AND family_id = 1;
UPDATE crops SET crop_type = 'Legume'    WHERE (crop_type IS NULL OR crop_type = '') AND family_id = 2;
UPDATE crops SET crop_type = 'Root crop' WHERE (crop_type IS NULL OR crop_type = '') AND family_id IN (7, 9, 10);
UPDATE crops SET crop_type = 'Vegetable' WHERE (crop_type IS NULL OR crop_type = '');
UPDATE crops SET crop_type = 'Other'
 WHERE crop_type NOT IN ('Cereal','Legume','Vegetable','Root crop','Fruit','Fiber','Other');

-- 3. Crop type is now required, like the form
ALTER TABLE crops MODIFY crop_type VARCHAR(50) NOT NULL DEFAULT 'Other';
