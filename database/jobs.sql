-- 4WAY ROLEPLAY job definitions for ESX Legacy
-- Safe to run repeatedly: existing job names and grade pairs are not duplicated.
INSERT IGNORE INTO `jobs` (`name`, `label`) VALUES
('police','Rendőrség'),
('sheriff','Megyei rendészet'),
('ambulance','Mentőszolgálat'),
('mechanic','Szerelő'),
('taxi','Taxis'),
('reporter','Sajtó'),
('realestate','Ingatlanügynök'),
('cardealer','Autókereskedő'),
('delivery','Futárszolgálat'),
('trucker','Kamionos'),
('lumberjack','Favágó'),
('miner','Bányász'),
('builder','Építőmunkás'),
('farmer','Gazdálkodó'),
('fisherman','Horgász'),
('garbage','Hulladékszállító'),
('tow','Autómentő'),
('security','Biztonsági őr'),
('busdriver','Buszsofőr'),
('electrician','Villanyszerelő'),
('diver','Búvár'),
('hunter','Vadász'),
('journalist','Újságíró'),
('pilot','Pilóta')
ON DUPLICATE KEY UPDATE `label` = VALUES(`label`);

-- job_grades uses an auto-increment id; insert only missing (job_name, grade) pairs.
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'police', 0, 'trainee', 'Rendőrség – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='police' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'police', 1, 'worker', 'Rendőrség – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='police' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'police', 2, 'senior', 'Rendőrség – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='police' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'police', 3, 'boss', 'Rendőrség – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='police' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'sheriff', 0, 'trainee', 'Megyei rendészet – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='sheriff' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'sheriff', 1, 'worker', 'Megyei rendészet – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='sheriff' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'sheriff', 2, 'senior', 'Megyei rendészet – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='sheriff' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'sheriff', 3, 'boss', 'Megyei rendészet – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='sheriff' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'ambulance', 0, 'trainee', 'Mentőszolgálat – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='ambulance' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'ambulance', 1, 'worker', 'Mentőszolgálat – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='ambulance' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'ambulance', 2, 'senior', 'Mentőszolgálat – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='ambulance' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'ambulance', 3, 'boss', 'Mentőszolgálat – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='ambulance' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'mechanic', 0, 'trainee', 'Szerelő – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='mechanic' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'mechanic', 1, 'worker', 'Szerelő – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='mechanic' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'mechanic', 2, 'senior', 'Szerelő – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='mechanic' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'mechanic', 3, 'boss', 'Szerelő – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='mechanic' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'taxi', 0, 'trainee', 'Taxis – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='taxi' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'taxi', 1, 'worker', 'Taxis – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='taxi' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'taxi', 2, 'senior', 'Taxis – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='taxi' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'taxi', 3, 'boss', 'Taxis – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='taxi' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'reporter', 0, 'trainee', 'Sajtó – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='reporter' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'reporter', 1, 'worker', 'Sajtó – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='reporter' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'reporter', 2, 'senior', 'Sajtó – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='reporter' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'reporter', 3, 'boss', 'Sajtó – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='reporter' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'realestate', 0, 'trainee', 'Ingatlanügynök – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='realestate' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'realestate', 1, 'worker', 'Ingatlanügynök – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='realestate' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'realestate', 2, 'senior', 'Ingatlanügynök – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='realestate' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'realestate', 3, 'boss', 'Ingatlanügynök – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='realestate' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'cardealer', 0, 'trainee', 'Autókereskedő – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='cardealer' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'cardealer', 1, 'worker', 'Autókereskedő – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='cardealer' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'cardealer', 2, 'senior', 'Autókereskedő – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='cardealer' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'cardealer', 3, 'boss', 'Autókereskedő – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='cardealer' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'delivery', 0, 'trainee', 'Futárszolgálat – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='delivery' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'delivery', 1, 'worker', 'Futárszolgálat – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='delivery' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'delivery', 2, 'senior', 'Futárszolgálat – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='delivery' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'delivery', 3, 'boss', 'Futárszolgálat – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='delivery' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'trucker', 0, 'trainee', 'Kamionos – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='trucker' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'trucker', 1, 'worker', 'Kamionos – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='trucker' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'trucker', 2, 'senior', 'Kamionos – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='trucker' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'trucker', 3, 'boss', 'Kamionos – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='trucker' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'lumberjack', 0, 'trainee', 'Favágó – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='lumberjack' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'lumberjack', 1, 'worker', 'Favágó – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='lumberjack' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'lumberjack', 2, 'senior', 'Favágó – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='lumberjack' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'lumberjack', 3, 'boss', 'Favágó – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='lumberjack' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'miner', 0, 'trainee', 'Bányász – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='miner' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'miner', 1, 'worker', 'Bányász – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='miner' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'miner', 2, 'senior', 'Bányász – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='miner' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'miner', 3, 'boss', 'Bányász – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='miner' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'builder', 0, 'trainee', 'Építőmunkás – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='builder' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'builder', 1, 'worker', 'Építőmunkás – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='builder' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'builder', 2, 'senior', 'Építőmunkás – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='builder' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'builder', 3, 'boss', 'Építőmunkás – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='builder' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'farmer', 0, 'trainee', 'Gazdálkodó – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='farmer' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'farmer', 1, 'worker', 'Gazdálkodó – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='farmer' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'farmer', 2, 'senior', 'Gazdálkodó – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='farmer' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'farmer', 3, 'boss', 'Gazdálkodó – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='farmer' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'fisherman', 0, 'trainee', 'Horgász – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='fisherman' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'fisherman', 1, 'worker', 'Horgász – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='fisherman' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'fisherman', 2, 'senior', 'Horgász – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='fisherman' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'fisherman', 3, 'boss', 'Horgász – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='fisherman' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'garbage', 0, 'trainee', 'Hulladékszállító – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='garbage' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'garbage', 1, 'worker', 'Hulladékszállító – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='garbage' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'garbage', 2, 'senior', 'Hulladékszállító – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='garbage' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'garbage', 3, 'boss', 'Hulladékszállító – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='garbage' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'tow', 0, 'trainee', 'Autómentő – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='tow' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'tow', 1, 'worker', 'Autómentő – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='tow' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'tow', 2, 'senior', 'Autómentő – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='tow' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'tow', 3, 'boss', 'Autómentő – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='tow' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'security', 0, 'trainee', 'Biztonsági őr – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='security' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'security', 1, 'worker', 'Biztonsági őr – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='security' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'security', 2, 'senior', 'Biztonsági őr – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='security' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'security', 3, 'boss', 'Biztonsági őr – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='security' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'busdriver', 0, 'trainee', 'Buszsofőr – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='busdriver' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'busdriver', 1, 'worker', 'Buszsofőr – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='busdriver' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'busdriver', 2, 'senior', 'Buszsofőr – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='busdriver' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'busdriver', 3, 'boss', 'Buszsofőr – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='busdriver' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'electrician', 0, 'trainee', 'Villanyszerelő – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='electrician' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'electrician', 1, 'worker', 'Villanyszerelő – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='electrician' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'electrician', 2, 'senior', 'Villanyszerelő – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='electrician' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'electrician', 3, 'boss', 'Villanyszerelő – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='electrician' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'diver', 0, 'trainee', 'Búvár – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='diver' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'diver', 1, 'worker', 'Búvár – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='diver' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'diver', 2, 'senior', 'Búvár – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='diver' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'diver', 3, 'boss', 'Búvár – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='diver' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'hunter', 0, 'trainee', 'Vadász – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='hunter' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'hunter', 1, 'worker', 'Vadász – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='hunter' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'hunter', 2, 'senior', 'Vadász – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='hunter' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'hunter', 3, 'boss', 'Vadász – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='hunter' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'journalist', 0, 'trainee', 'Újságíró – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='journalist' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'journalist', 1, 'worker', 'Újságíró – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='journalist' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'journalist', 2, 'senior', 'Újságíró – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='journalist' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'journalist', 3, 'boss', 'Újságíró – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='journalist' AND `grade`=3);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'pilot', 0, 'trainee', 'Pilóta – Gyakornok', 100, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='pilot' AND `grade`=0);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'pilot', 1, 'worker', 'Pilóta – Munkatárs', 180, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='pilot' AND `grade`=1);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'pilot', 2, 'senior', 'Pilóta – Tapasztalt', 260, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='pilot' AND `grade`=2);
INSERT IGNORE INTO `job_grades` (`job_name`, `grade`, `name`, `label`, `salary`, `skin_male`, `skin_female`)
SELECT 'pilot', 3, 'boss', 'Pilóta – Vezető', 350, '{}', '{}'
WHERE NOT EXISTS (SELECT 1 FROM `job_grades` WHERE `job_name`='pilot' AND `grade`=3);
