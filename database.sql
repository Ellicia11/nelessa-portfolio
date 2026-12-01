-- Run this SQL after selecting the target database in TiDB Cloud.
-- Do not put database passwords or credentials in this file.

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL
);

-- Demo login: username = admin, password = password. Change immediately after deployment.
INSERT INTO users (username, password)
VALUES ('admin', '$2y$12$U9MM/7vnGeVNXPQTnGlkze4hRjwNS6Pn4R2kV0NTfeymOeBEJlH2S')
ON DUPLICATE KEY UPDATE username = VALUES(username);

CREATE TABLE IF NOT EXISTS personal_info (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(150) NOT NULL,
  title VARCHAR(150),
  short_bio TEXT,
  about_me TEXT,
  education VARCHAR(255),
  location VARCHAR(150),
  career_interest VARCHAR(255),
  email VARCHAR(150),
  phone VARCHAR(50),
  profile_picture VARCHAR(255) NULL
);

CREATE TABLE IF NOT EXISTS skills (
  id INT AUTO_INCREMENT PRIMARY KEY,
  skill_name VARCHAR(150) NOT NULL,
  category VARCHAR(150) NOT NULL DEFAULT 'General',
  proficiency INT NOT NULL DEFAULT 50
);

CREATE TABLE IF NOT EXISTS projects (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(180) NOT NULL,
  description TEXT,
  tech_stack VARCHAR(255),
  project_url VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS experience (
  id INT AUTO_INCREMENT PRIMARY KEY,
  entry_type VARCHAR(30) NOT NULL DEFAULT 'Work',
  title VARCHAR(180) NOT NULL,
  organization VARCHAR(180) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE NULL,
  description TEXT
);

INSERT INTO personal_info (full_name, title, short_bio, about_me, education, location, career_interest, email, phone)
SELECT 'Nelessa P. Morillo', 'BSIT Student & Network Developer',
'Hello! I am an Information Technology student who is passionate about technology and learning new skills. I have basic experience in CCTV installation, cable wiring, and troubleshooting. I aim to improve my knowledge and become a successful IT professional in the future.',
'I am a Bachelor of Science in Information Technology student who enjoys learning how technology works and how it can make everyday tasks easier. I am continuously developing my technical, communication, and problem-solving skills as I prepare for a career in the IT industry.',
'Bachelor of Science in Information Technology', 'Philippines',
'Web Development • IT Support • Cybersecurity • Network Administration',
'your.email@example.com', ''
WHERE NOT EXISTS (SELECT 1 FROM personal_info);

INSERT INTO skills (skill_name, category, proficiency)
SELECT 'Web Development', 'HTML, CSS, PHP, and MySQL', 70
WHERE NOT EXISTS (SELECT 1 FROM skills WHERE skill_name='Web Development');
INSERT INTO skills (skill_name, category, proficiency)
SELECT 'Technical Support', 'Computer troubleshooting, setup, and maintenance', 70
WHERE NOT EXISTS (SELECT 1 FROM skills WHERE skill_name='Technical Support');
INSERT INTO skills (skill_name, category, proficiency)
SELECT 'CCTV Installation & Cabling', 'Camera installation, wiring, and troubleshooting', 75
WHERE NOT EXISTS (SELECT 1 FROM skills WHERE skill_name='CCTV Installation & Cabling');

INSERT INTO projects (title, description, tech_stack, project_url)
SELECT 'Dynamic Portfolio Website', 'A responsive personal portfolio with a PHP and MySQL administration dashboard.', 'PHP, MySQL, HTML, CSS', ''
WHERE NOT EXISTS (SELECT 1 FROM projects WHERE title='Dynamic Portfolio Website');
INSERT INTO projects (title, description, tech_stack, project_url)
SELECT 'CCTV Installation & Setup', 'Practical work involving CCTV camera installation, cable wiring, and troubleshooting.', 'CCTV, Cabling, Technical Support', ''
WHERE NOT EXISTS (SELECT 1 FROM projects WHERE title='CCTV Installation & Setup');

INSERT INTO experience (entry_type, title, organization, start_date, end_date, description)
SELECT 'Education', 'Bachelor of Science in Information Technology', 'College Student', '2024-08-01', NULL, 'Developing knowledge in web systems, programming, databases, and information security.'
WHERE NOT EXISTS (SELECT 1 FROM experience WHERE title='Bachelor of Science in Information Technology');
INSERT INTO experience (entry_type, title, organization, start_date, end_date, description)
SELECT 'Work', 'CCTV Installer and Technician', 'Hands-on Technical Experience', '2024-08-01', NULL, 'Installed and repaired CCTV camera systems; performed cable installation, wiring, and maintenance; assisted in troubleshooting CCTV and network connections.'
WHERE NOT EXISTS (SELECT 1 FROM experience WHERE title='CCTV Installer and Technician');
