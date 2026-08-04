CREATE DATABASE IF NOT EXISTS goride;
USE goride;

DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS contact_messages;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS vehicle_categories;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  phone VARCHAR(20) NOT NULL,
  avatar_url VARCHAR(255),
  role ENUM('Admin', 'Customer') NOT NULL DEFAULT 'Customer',
  status ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
  password_hash VARCHAR(255),           -- customers only; NULL for admin-created staff rows
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE vehicle_categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE,
  description VARCHAR(255)
);

CREATE TABLE vehicles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  brand VARCHAR(50) NOT NULL,
  category_id INT NOT NULL,
  price INT NOT NULL,                    -- price per day, in Rs.
  availability ENUM('Available', 'Booked') NOT NULL DEFAULT 'Available',
  image_url VARCHAR(255),
  FOREIGN KEY (category_id) REFERENCES vehicle_categories(id) ON DELETE RESTRICT
);

CREATE TABLE bookings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  vehicle_id INT NOT NULL,
  pickup_date DATE NOT NULL,
  return_date DATE NOT NULL,
  status ENUM('Pending', 'Confirmed', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(id) ON DELETE CASCADE
);

CREATE TABLE payments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  amount INT NOT NULL,
  method ENUM('Card', 'Cash', 'Bank Transfer') NOT NULL,
  status ENUM('Paid', 'Pending', 'Failed') NOT NULL DEFAULT 'Pending',
  paid_on DATE NOT NULL,
  FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE
);

CREATE TABLE reviews (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  vehicle_id INT NOT NULL,
  rating TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
  review TEXT NOT NULL,
  created_at DATE NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (vehicle_id) REFERENCES vehicles(id) ON DELETE CASCADE
);

CREATE TABLE contact_messages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL,
  subject VARCHAR(150) NOT NULL,
  message TEXT NOT NULL,
  status ENUM('New', 'Replied', 'Closed') NOT NULL DEFAULT 'New',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (full_name, email, phone, avatar_url, role, status) VALUES
('John Silva',       'john.silva@gmail.com',  '077 123 4567', 'https://i.pravatar.cc/72?img=5',  'Customer', 'Active'),
('Amaya Fernando',   'amaya.f@gmail.com',     '071 987 6543', 'https://i.pravatar.cc/72?img=8',  'Customer', 'Active'),
('Ruwan Kumara',     'ruwan.k@gmail.com',     '076 555 1212', 'https://i.pravatar.cc/72?img=15', 'Customer', 'Inactive'),
('Sasith Perera',    'sasith@goride.lk',      '070 111 2233', 'https://i.pravatar.cc/72?img=20', 'Admin',    'Active'),
('Nadeesha Perera',  'nadeesha.p@gmail.com',  '077 222 3344', 'https://i.pravatar.cc/72?img=25', 'Customer', 'Active'),
('Ishara Dias',      'ishara.d@gmail.com',    '071 333 4455', 'https://i.pravatar.cc/72?img=32', 'Customer', 'Active'),
('Kasun Jayasuriya', 'kasun.j@gmail.com',     '076 444 5566', 'https://i.pravatar.cc/72?img=40', 'Customer', 'Inactive'),
('Dilani Wickrama',  'dilani.w@goride.lk',    '070 555 6677', 'https://i.pravatar.cc/72?img=45', 'Admin',    'Active');

INSERT INTO vehicle_categories (name, description) VALUES
('Sedan',  'Comfortable everyday cars for city driving'),
('SUV',    'Spacious rides built for families and rough roads'),
('Van',    'High-capacity vehicles for groups and cargo'),
('Bike',   'Quick, budget-friendly two-wheelers'),
('Luxury', 'Premium vehicles for special occasions');

INSERT INTO vehicles (name, brand, category_id, price, availability, image_url) VALUES
('Corolla Altis',   'Toyota',  (SELECT id FROM vehicle_categories WHERE name = 'Sedan'), 4500,  'Available', 'images/toyotocorolla.png'),
('Civic RS',        'Honda',   (SELECT id FROM vehicle_categories WHERE name = 'Sedan'), 5200,  'Available', 'images/civicsrs.png'),
('Vitz Hybrid',      'Toyota', (SELECT id FROM vehicle_categories WHERE name = 'Sedan'), 3800,  'Booked',    'images/vits.png'),
('Sportage EX',      'Kia',    (SELECT id FROM vehicle_categories WHERE name = 'SUV'),   8200,  'Available', 'images/sportage.png'),
('Fortuner Legend',  'Toyota', (SELECT id FROM vehicle_categories WHERE name = 'SUV'),   12500, 'Booked',    'images/fortrunner.png'),
('Duster Explore',   'Renault',(SELECT id FROM vehicle_categories WHERE name = 'SUV'),   7400,  'Available', 'images/duster.png'),
('HiAce Super GL',   'Toyota', (SELECT id FROM vehicle_categories WHERE name = 'Van'),   11000, 'Available', 'images/hiace.png'),
('Prado TX',         'Toyota', (SELECT id FROM vehicle_categories WHERE name = 'SUV'),   15500, 'Booked',    'images/prado.png');

INSERT INTO bookings (user_id, vehicle_id, pickup_date, return_date, status) VALUES
((SELECT id FROM users WHERE email = 'john.silva@gmail.com'),      (SELECT id FROM vehicles WHERE name = 'Corolla Altis'),  '2026-07-20', '2026-07-23', 'Confirmed'),
((SELECT id FROM users WHERE email = 'amaya.f@gmail.com'),         (SELECT id FROM vehicles WHERE name = 'Sportage EX'),    '2026-07-18', '2026-07-19', 'Completed'),
((SELECT id FROM users WHERE email = 'ruwan.k@gmail.com'),         (SELECT id FROM vehicles WHERE name = 'Fortuner Legend'),'2026-07-25', '2026-07-28', 'Pending'),
((SELECT id FROM users WHERE email = 'nadeesha.p@gmail.com'),      (SELECT id FROM vehicles WHERE name = 'Vitz Hybrid'),    '2026-07-15', '2026-07-16', 'Completed'),
((SELECT id FROM users WHERE email = 'ishara.d@gmail.com'),        (SELECT id FROM vehicles WHERE name = 'Civic RS'),       '2026-07-22', '2026-07-24', 'Confirmed'),
((SELECT id FROM users WHERE email = 'kasun.j@gmail.com'),         (SELECT id FROM vehicles WHERE name = 'HiAce Super GL'), '2026-08-01', '2026-08-03', 'Pending'),
((SELECT id FROM users WHERE email = 'john.silva@gmail.com'),      (SELECT id FROM vehicles WHERE name = 'Duster Explore'), '2026-06-10', '2026-06-12', 'Cancelled'),
((SELECT id FROM users WHERE email = 'amaya.f@gmail.com'),         (SELECT id FROM vehicles WHERE name = 'Prado TX'),       '2026-07-30', '2026-08-02', 'Pending');

INSERT INTO payments (booking_id, amount, method, status, paid_on) VALUES
(1, 13500, 'Card',          'Paid',    '2026-07-20'),
(2, 8200,  'Cash',          'Paid',    '2026-07-18'),
(3, 37500, 'Bank Transfer', 'Pending', '2026-07-25'),
(4, 3800,  'Card',          'Paid',    '2026-07-15'),
(5, 10400, 'Card',          'Paid',    '2026-07-22'),
(6, 22000, 'Bank Transfer', 'Pending', '2026-08-01'),
(7, 14800, 'Card',          'Failed',  '2026-06-10'),
(8, 46500, 'Card',          'Pending', '2026-07-30');

INSERT INTO reviews (user_id, vehicle_id, rating, review, created_at) VALUES
((SELECT id FROM users WHERE email = 'john.silva@gmail.com'),      (SELECT id FROM vehicles WHERE name = 'Corolla Altis'),  5, 'Smooth booking and the car was spotless.',      '2026-07-24'),
((SELECT id FROM users WHERE email = 'amaya.f@gmail.com'),         (SELECT id FROM vehicles WHERE name = 'Sportage EX'),    4, 'Great SUV, a bit pricey but worth it.',          '2026-07-19'),
((SELECT id FROM users WHERE email = 'nadeesha.p@gmail.com'),      (SELECT id FROM vehicles WHERE name = 'Vitz Hybrid'),    5, 'Fuel economy was excellent for our trip.',       '2026-07-16'),
((SELECT id FROM users WHERE email = 'ishara.d@gmail.com'),        (SELECT id FROM vehicles WHERE name = 'Civic RS'),       3, 'Good car but pickup took longer than expected.','2026-07-25'),
((SELECT id FROM users WHERE email = 'kasun.j@gmail.com'),         (SELECT id FROM vehicles WHERE name = 'HiAce Super GL'), 5, 'Perfect for our group trip to Ella.',            '2026-08-04'),
((SELECT id FROM users WHERE email = 'ruwan.k@gmail.com'),         (SELECT id FROM vehicles WHERE name = 'Fortuner Legend'),4, 'Comfortable ride, will book again.',             '2026-07-29');

INSERT INTO contact_messages (name, email, subject, message, status) VALUES
('Tharindu Silva',      'tharindu.s@gmail.com',  'Question about insurance', 'Does the rental price include full insurance coverage?', 'New'),
('Chamari Rathnayake',  'chamari.r@gmail.com',   'Refund request',           'I\'d like to request a refund for a cancelled booking.',  'Replied'),
('Nimal Perera',        'nimal.p@gmail.com',     'Corporate rental rates',   'Do you offer discounted rates for corporate bookings?',   'New'),
('Sanduni Weerasinghe', 'sanduni.w@gmail.com',   'App bug report',           'The date picker doesn\'t work on my phone\'s browser.',   'Closed'),
('Roshan Fernando',     'roshan.f@gmail.com',    'Extend booking',           'Can I extend my current booking by two more days?',       'Replied'),
('Dilani Wickrama',     'dilani.w@gmail.com',    'Partnership inquiry',      'We\'d like to discuss a fleet partnership opportunity.',   'New');
