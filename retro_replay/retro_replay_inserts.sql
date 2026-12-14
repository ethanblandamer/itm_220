INSERT INTO `genre` (`genre_id`, `genre_name`) VALUES
  (1, 'Platformer'),
  (2, 'Racing'),
  (3, 'RPG'),
  (4, 'Puzzle'),
  (5, 'Shooter'),
  (6, 'Action-Adventure');
INSERT INTO `console` (`console_id`, `console_name`) VALUES
  (1, 'Nintendo Entertainment System'),
  (2, 'Super Nintendo Entertainment System'),
  (3, 'Sega Genesis'),
  (4, 'Game Boy'),
  (5, 'Atari 2600');

INSERT INTO `game_condition` (`condition_id`, `condition_name`) VALUES
  (1, 'Loose'),
  (2, 'Boxed'),
  (3, 'Cart only');

INSERT INTO `game` (`game_id`, `game_name`, `genre_id`, `release_year`) VALUES
  (1, 'Super Pixel Quest', 1, 1989),
  (2, 'Neon Drift 2', 2, 1994),
  (3, 'Dungeon Byte', 3, 1992),
  (4, 'Monster Match', 4, 1991),
  (5, 'Laser Harbor', 5, 1982),
  (6, 'Metroid', 6, 1986);

INSERT INTO `game_edition` (`edition_id`, `game_id`, `console_id`, `condition_id`) VALUES
  (1, 1, 1, 1),
  (2, 1, 1, 2),
  (3, 2, 2, 1),
  (4, 2, 2, 3),
  (5, 3, 3, 2),
  (6, 3, 3, 1),
  (7, 4, 4, 1),
  (8, 4, 4, 2),
  (9, 5, 5, 1),
  (10, 5, 5, 2),
  (11, 6, 1, 1),
  (12, 6, 1, 2);

INSERT INTO `pricing` (`edition_id`, `list_price`) VALUES
  (1, '39.99'),
  (2, '59.99'),
  (3, '29.99'),
  (4, '34.99'),
  (5, '74.99'),
  (6, '49.99'),
  (7, '24.99'),
  (8, '44.99'),
  (9, '19.99'),
  (10, '29.99'),
  (11, '34.99'),
  (12, '54.99');

INSERT INTO `inventory` (`inventory_id`, `edition_id`, `quantity_on_hand`, `shelf_location`, `reorder_level`) VALUES
  (1, 1, 3, 'A1', 2),
  (2, 2, 1, 'A2', 1),
  (3, 3, 4, 'B1', 2),
  (4, 4, 2, 'B2', 1),
  (5, 5, 1, 'C1', 1),
  (6, 6, 2, 'C2', 1),
  (7, 7, 5, 'D1', 3),
  (8, 8, 1, 'D2', 1),
  (9, 9, 6, 'E1', 2),
  (10, 10, 2, 'E2', 1),
  (11, 11, 4, 'F1', 2),
  (12, 12, 1, 'F2', 1);

INSERT INTO `customer` (`customer_id`, `first_name`, `last_name`, `email`, `phone_number`) VALUES
  (1, 'Alex', 'Morgan', 'alex.morgan@email.com', '208-555-0141'),
  (2, 'Jordan', 'Lee', 'jordan.lee@email.com', '208-555-0198'),
  (3, 'Priya', 'Shah', 'priya.shah@email.com', '208-555-0177'),
  (4, 'Sam', 'Carter', 'sam.carter@email.com', '208-555-0182'),
  (5, 'Taylor', 'Kim', 'taylor.kim@email.com', '208-555-0166');

INSERT INTO `cashier` (`cashier_id`, `cashier_name`) VALUES
  (1, 'T. Reyes'),
  (2, 'M. Patel');

INSERT INTO `store` (`store_id`, `store_location`) VALUES
  (1, 'Boise'),
  (2, 'Nampa');

INSERT INTO `sale` (`sale_id`, `sale_date`, `customer_id`, `edition_id`, `unit_price`, `discount`, `cashier_id`, `store_id`) VALUES
  ('S1001', '2026-02-01', 1, 1, '39.99', NULL, 1, 1),
  ('S1002', '2026-02-01', 1, 7, '24.99', '5.0', 1, 1),
  ('S1003', '2026-02-02', 2, 3, '29.99', NULL, 2, 1),
  ('S1004', '2026-02-02', 3, 6, '49.99', NULL, 2, 1),
  ('S1005', '2026-02-03', 2, 9, '19.99', NULL, 1, 2),
  ('S1006', '2026-02-03', 4, 2, '59.99', '10.0', 1, 1),
  ('S1007', '2026-02-04', 3, 8, '44.99', NULL, 2, 2),
  ('S1008', '2026-02-04', 5, 4, '34.99', NULL, 2, 1),
  ('S1009', '2026-02-05', 1, 5, '74.99', '15.0', 1, 1),
  ('S1010', '2026-02-05', 5, 10, '29.99', NULL, 2, 1),
  ('S1011', '2026-02-06', 4, 11, '34.99', NULL, 1, 1);