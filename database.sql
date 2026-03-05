-- =====================================================
-- DATABASE SETUP FOR ACCESSIBLE FORM ASSISTANT
-- =====================================================

-- Create database
CREATE DATABASE IF NOT EXISTS accessible_forms;
USE accessible_forms;

-- =====================================================
-- TABLE: users
-- Stores user information and accessibility preferences
-- =====================================================

-- =====================================================
-- TABLE: forms
-- Stores uploaded forms and processed data
-- =====================================================
CREATE TABLE IF NOT EXISTS forms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  uploaded_image VARCHAR(255) NOT NULL,
  extracted_text TEXT,
  translated_text TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  notes TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- SAMPLE DATA (Optional - for testing)
-- =====================================================

-- Insert sample user (password: 'test123' hashed with bcrypt)
-- Note: You should register users through the API in production
INSERT INTO forms (filename, filepath, extracted_text, notes) VALUES
('sample_form.jpg', '/uploads/sample_form.jpg', 'Sample extracted text from form...', 'Demo form for testing purposes');

-- =====================================================
-- VERIFY TABLES
-- =====================================================
SHOW TABLES;
DESCRIBE users;
DESCRIBE forms;

-- =====================================================
-- USEFUL QUERIES
-- =====================================================

-- Get all users
-- SELECT * FROM users;

-- Get all forms for a specific user
-- SELECT * FROM forms WHERE user_id = 1;

-- Get user with their forms count
-- SELECT u.id, u.name, u.email, COUNT(f.id) as form_count 
-- FROM users u 
-- LEFT JOIN forms f ON u.id = f.user_id 
-- GROUP BY u.id;
