-- Cisse Confort Hotel veritabanı
-- Orijinal .sql dosyası depoda olmadığı için PHP kodundan yeniden oluşturuldu.
-- Önce veritabanını seçin, sonra bu dosyayı içe aktarın (phpMyAdmin > Import).

SET NAMES utf8mb4;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  fullname VARCHAR(150) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('user','admin') NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE room_types (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE rooms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  room_number INT NOT NULL UNIQUE,
  room_type_id INT NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  status ENUM('available','booked') NOT NULL DEFAULT 'available',
  FOREIGN KEY (room_type_id) REFERENCES room_types(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE reservations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  room_id INT NOT NULL,
  check_in DATE NOT NULL,
  check_out DATE NOT NULL,
  status ENUM('pending','approved','cancelled') NOT NULL DEFAULT 'pending',
  nights INT NOT NULL DEFAULT 0,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE reservation_logs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  room_id INT NOT NULL,
  status VARCHAR(20) NOT NULL,
  action_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO room_types (id, name) VALUES
  (1, 'Tek Kişilik Oda'),
  (2, 'Çift Kişilik Oda'),
  (3, 'Dörtlü Oda'),
  (4, 'Deluxe Aile Odası');

-- 15 kat, her katta 4 oda (son rakam oda tipidir)
INSERT INTO rooms (room_number, room_type_id, price, status) VALUES
  (101, 1, 700, 'available'),
  (102, 2, 1200, 'available'),
  (103, 3, 1800, 'available'),
  (104, 4, 2500, 'available'),
  (201, 1, 700, 'available'),
  (202, 2, 1200, 'available'),
  (203, 3, 1800, 'available'),
  (204, 4, 2500, 'available'),
  (301, 1, 700, 'available'),
  (302, 2, 1200, 'available'),
  (303, 3, 1800, 'available'),
  (304, 4, 2500, 'available'),
  (401, 1, 700, 'available'),
  (402, 2, 1200, 'available'),
  (403, 3, 1800, 'available'),
  (404, 4, 2500, 'available'),
  (501, 1, 700, 'available'),
  (502, 2, 1200, 'available'),
  (503, 3, 1800, 'available'),
  (504, 4, 2500, 'available'),
  (601, 1, 700, 'available'),
  (602, 2, 1200, 'available'),
  (603, 3, 1800, 'available'),
  (604, 4, 2500, 'available'),
  (701, 1, 700, 'available'),
  (702, 2, 1200, 'available'),
  (703, 3, 1800, 'available'),
  (704, 4, 2500, 'available'),
  (801, 1, 700, 'available'),
  (802, 2, 1200, 'available'),
  (803, 3, 1800, 'available'),
  (804, 4, 2500, 'available'),
  (901, 1, 700, 'available'),
  (902, 2, 1200, 'available'),
  (903, 3, 1800, 'available'),
  (904, 4, 2500, 'available'),
  (1001, 1, 700, 'available'),
  (1002, 2, 1200, 'available'),
  (1003, 3, 1800, 'available'),
  (1004, 4, 2500, 'available'),
  (1101, 1, 700, 'available'),
  (1102, 2, 1200, 'available'),
  (1103, 3, 1800, 'available'),
  (1104, 4, 2500, 'available'),
  (1201, 1, 700, 'available'),
  (1202, 2, 1200, 'available'),
  (1203, 3, 1800, 'available'),
  (1204, 4, 2500, 'available'),
  (1301, 1, 700, 'available'),
  (1302, 2, 1200, 'available'),
  (1303, 3, 1800, 'available'),
  (1304, 4, 2500, 'available'),
  (1401, 1, 700, 'available'),
  (1402, 2, 1200, 'available'),
  (1403, 3, 1800, 'available'),
  (1404, 4, 2500, 'available'),
  (1501, 1, 700, 'available'),
  (1502, 2, 1200, 'available'),
  (1503, 3, 1800, 'available'),
  (1504, 4, 2500, 'available');

-- Yönetici: siteden normal kayıt olup phpMyAdmin'de rolünüzü değiştirin:
--   UPDATE users SET role = 'admin' WHERE email = 'sizin@epostaniz';
