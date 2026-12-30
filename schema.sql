-- Optional MySQL schema from the project PPT (slide 10).
-- Use this when you extend the project with a PHP backend on XAMPP.
-- GitHub Pages cannot run PHP or MySQL, so index.html does not need it.
CREATE DATABASE IF NOT EXISTS resume_analyzer;
USE resume_analyzer;

CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,          -- store password_hash() output
  role ENUM('user','admin') DEFAULT 'user'
);

CREATE TABLE resumes (
  resume_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  file VARCHAR(255),
  extracted_text MEDIUMTEXT,
  score INT,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE jobs (
  job_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  description TEXT,
  required_skills TEXT                      -- comma-separated skill names
);

CREATE TABLE analyses (
  analysis_id INT AUTO_INCREMENT PRIMARY KEY,
  resume_id INT NOT NULL,
  job_id INT,
  match_score INT,
  missing_skills TEXT,
  FOREIGN KEY (resume_id) REFERENCES resumes(resume_id) ON DELETE CASCADE,
  FOREIGN KEY (job_id) REFERENCES jobs(job_id) ON DELETE SET NULL
);
