-- ==========================================================
-- PawsitiveCare Relational Database Schema & Seed Data
-- ==========================================================

CREATE DATABASE IF NOT EXISTS pawsitivecare;
USE pawsitivecare;

-- 1. USERS TABLE (Adopters & Rescue Team Volunteers)
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('adopter', 'rescuer') NOT NULL DEFAULT 'adopter',
    org_name VARCHAR(150) NULL, -- Populated when role = 'rescuer'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. ANIMALS TABLE (Sanctuary & Foster Care Records)
CREATE TABLE animals (
    animal_id VARCHAR(20) PRIMARY KEY, -- e.g., 'PAW-2024-001'
    name VARCHAR(80) NOT NULL,
    species VARCHAR(50) NOT NULL,
    breed VARCHAR(100),
    age VARCHAR(30),
    sex ENUM('Male', 'Female', 'Unknown') DEFAULT 'Unknown',
    rescued_location VARCHAR(200) NOT NULL,
    status ENUM('Under Treatment', 'Available for adoption', 'In foster care', 'Adopted') NOT NULL DEFAULT 'Under Treatment',
    monthly_need DECIMAL(10, 2) NOT NULL,
    current_support DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    image_url TEXT,
    story TEXT,
    medical_history TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. RESCUE REPORTS TABLE (Emergency Incident Intake)
CREATE TABLE rescue_reports (
    report_id VARCHAR(20) PRIMARY KEY, -- e.g., 'REP-9082'
    reporter_user_id INT NULL,         -- Nullable so unauthenticated spotters can also report
    reporter_name VARCHAR(100) NOT NULL,
    contact_phone VARCHAR(20) NOT NULL,
    species VARCHAR(50) NOT NULL,
    animal_count INT NOT NULL DEFAULT 1,
    animal_condition TEXT NOT NULL,
    urgency ENUM('Low', 'Medium', 'High', 'Critical') NOT NULL DEFAULT 'Medium',
    location VARCHAR(255) NOT NULL,
    date_observed VARCHAR(50),
    status ENUM('Reported', 'Rescue Assigned', 'Under Treatment', 'In foster care', 'Closed') NOT NULL DEFAULT 'Reported',
    assigned_team VARCHAR(150) DEFAULT 'Pending Verification',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reporter_user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

-- 4. SPONSORSHIP PLANS TABLE (Monthly Care Tiers)
CREATE TABLE sponsorship_plans (
    plan_id VARCHAR(30) PRIMARY KEY, -- 'basic', 'nutrition', 'extended'
    plan_name VARCHAR(100) NOT NULL,
    monthly_amount DECIMAL(10, 2) NOT NULL,
    description TEXT NOT NULL
);

-- 5. VIRTUAL ADOPTIONS TABLE (Sponsorships & Certificates)
CREATE TABLE virtual_adoptions (
    adoption_id VARCHAR(20) PRIMARY KEY, -- e.g., 'VAD-4401'
    animal_id VARCHAR(20) NOT NULL,
    supporter_user_id INT NULL,
    supporter_name VARCHAR(100) NOT NULL,
    plan_id VARCHAR(30) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    certificate_id VARCHAR(30) NOT NULL UNIQUE, -- e.g., 'CERT-PAW-9912'
    adopted_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (animal_id) REFERENCES animals(animal_id) ON DELETE CASCADE,
    FOREIGN KEY (supporter_user_id) REFERENCES users(user_id) ON DELETE SET NULL,
    FOREIGN KEY (plan_id) REFERENCES sponsorship_plans(plan_id)
);

-- ==========================================================
-- INITIAL SEED DATA (Matches Frontend Prototype State)
-- ==========================================================

INSERT INTO sponsorship_plans (plan_id, plan_name, monthly_amount, description) VALUES
('basic', 'Basic Care Support', 500.00, 'Essential daily balanced meals and clean shelter bedding.'),
('nutrition', 'Nutrition & Wellness Support', 1200.00, 'Vaccinations, specialized therapeutic diet, and tick & flea prevention.'),
('extended', 'Extended Medical Care', 2500.00, 'Post-trauma recovery, diagnostics, X-rays, and hands-on vet care.');

INSERT INTO animals (animal_id, name, species, breed, age, sex, rescued_location, status, monthly_need, current_support, image_url, story, medical_history) VALUES
('PAW-2024-001', 'Sheru', 'Dog', 'Indian Pariah Mix', '2.5 years', 'Male', 'Sector 14, Gurugram', 'Under Treatment', 1200.00, 1200.00, 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&w=800&q=80', 'Found with a fractured hind leg following a traffic accident. Surgery was successful and he is now undergoing physical rehab.', 'Fracture pinning done. Anti-rabies and 9-in-1 vaccination completed.'),
('PAW-2024-002', 'Billi', 'Cat', 'Domestic Short Hair', '8 months', 'Female', 'Indiranagar, Bengaluru', 'Available for adoption', 800.00, 500.00, 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=800&q=80', 'Found abandoned in a cardboard box during heavy rain. Fully recovered, active, and very friendly.', 'Treated for hypothermia and malnourishment. Fully vaccinated and spayed.'),
('PAW-2024-003', 'Tara', 'Cow / Calf', 'Desi Stray', '1.2 years', 'Female', 'GT Road, Karnal', 'In foster care', 2500.00, 1700.00, 'https://images.unsplash.com/photo-1570042225831-d98fa7577f1e?auto=format&fit=crop&w=800&q=80', 'Rescued from plastic waste impaction. Rumenotomy completed successfully at the sanctuary paddock.', 'Post-op wound dressing done. Currently on a green fodder and mineral supplement diet.');

INSERT INTO rescue_reports (report_id, reporter_name, contact_phone, species, animal_count, animal_condition, urgency, location, date_observed, status, assigned_team, notes) VALUES
('REP-9082', 'Priya Sharma', '+91 98765 43210', 'Dog', 1, 'Injured paw, bleeding visibly', 'High', 'Opposite Metro Pillar 218, Kaloor, Kochi', 'Today, 09:30 AM', 'Rescue Assigned', 'Kochi Paws Rapid Rescue', 'Under the tea stall bench. Whimpering in pain.'),
('REP-9083', 'Arun Joy', '+91 98111 22334', 'Puppies (Litter)', 4, 'Abandoned newborn pups, mother missing', 'Critical', 'Construction basement, Sector 62, Noida', 'Yesterday, 07:15 AM', 'Under Treatment', 'Noida Animal Aid Society', 'Pups shivering. Need immediate formula feeding.');

INSERT INTO virtual_adoptions (adoption_id, animal_id, supporter_name, plan_id, amount, certificate_id, adopted_date) VALUES
('VAD-4401', 'PAW-2024-001', 'Ananya Iyer', 'nutrition', 1200.00, 'CERT-PAW-9912', '2024-02-14');