-- Buat database utama untuk SIPKANTI
CREATE DATABASE IF NOT EXISTS sipkanti CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'sipkanti_user'@'%' IDENTIFIED BY 'sipkanti_pass!';

GRANT ALL PRIVILEGES ON sipkanti.* TO 'sipkanti_user'@'%';
GRANT CREATE ROUTINE, ALTER ROUTINE, EXECUTE, CREATE TEMPORARY TABLES ON sipkanti.* TO 'sipkanti_user'@'%';
FLUSH PRIVILEGES;


-- Buat database utama untuk MONEV
CREATE DATABASE IF NOT EXISTS monev CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'monev_user'@'%' IDENTIFIED BY 'monev_pass!';

GRANT ALL PRIVILEGES ON monev.* TO 'monev_user'@'%';
GRANT CREATE ROUTINE, ALTER ROUTINE, EXECUTE, CREATE TEMPORARY TABLES ON monev.* TO 'monev_user'@'%';
FLUSH PRIVILEGES;


-- Buat database utama untuk KSB_LAPOR
CREATE DATABASE IF NOT EXISTS ksb_lapor CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'ksb_lapor_user'@'%' IDENTIFIED BY 'ksb_lapor_pass!';

GRANT ALL PRIVILEGES ON ksb_lapor.* TO 'ksb_lapor_user'@'%';
GRANT CREATE ROUTINE, ALTER ROUTINE, EXECUTE, CREATE TEMPORARY TABLES ON ksb_lapor.* TO 'ksb_lapor_user'@'%';
FLUSH PRIVILEGES;
