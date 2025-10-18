-- Create clubhouse database
CREATE DATABASE IF NOT EXISTS clubhouse;
USE clubhouse;

-- Users
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dob DATE,
    phone VARCHAR(20),
    address TEXT,
    role ENUM('Admin','Adoptor','Donor','Medical','Volunteer','Caretaker'),
    specialization VARCHAR(100),
    permissions VARCHAR(20),
    password VARCHAR(255),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20),
    last_login DATETIME,
    last_logout DATETIME,
    is_active TINYINT(1) DEFAULT 1,
    deleted_at DATETIME
);

-- Kennel
CREATE TABLE kennel (
    kennel_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    capacity INT,
    size VARCHAR(50),
    species_allowed VARCHAR(100),
    current_occupancy INT,
    status VARCHAR(50),
    is_active TINYINT(1) DEFAULT 1,
    kennel_type ENUM('Regular','Emergency')
);

-- Animal
CREATE TABLE animal (
    animal_id INT AUTO_INCREMENT PRIMARY KEY,
    kennel_id INT,
    name VARCHAR(50),
    colour VARCHAR(50),
    species VARCHAR(50),
    breed VARCHAR(50),
    sex VARCHAR(10),
    age INT,
    health_status VARCHAR(50),
    eligible_for_adoption ENUM('Available','Pending','Adopted','On Hold','Not Available'),
    is_vaccinated ENUM('Vaccinated','Not Vaccinated'),
    is_neutered_spayed ENUM('Neutered/Spayed','Not Neutered/Spayed'),
    rescue_date DATE,
    rescue_circumstances TEXT,
    adoption_status VARCHAR(50),
    image_url TEXT,
    notes TEXT,
    photo VARCHAR(255),
    is_active TINYINT(1) DEFAULT 1,
    deleted_at DATETIME,
    foster_volunteer_id INT
);

-- Adoption
CREATE TABLE adoption (
    adoption_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    animal_id INT,
    adoption_date DATETIME,
    status VARCHAR(50),
    notes VARCHAR(255),
    screening_process TEXT,
    is_active TINYINT(1) DEFAULT 1,
    proof_of_address VARCHAR(45),
    copy_of_id VARCHAR(45),
    letter_of_authorisation VARCHAR(45)
);

-- Campaign
CREATE TABLE campaign (
    campaign_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    description TEXT,
    start_date DATE,
    end_date DATE,
    goal_amount DECIMAL(10,2),
    campaign_type VARCHAR(255),
    status VARCHAR(50),
    is_active TINYINT(1) DEFAULT 1
);

-- Cruelty Report
CREATE TABLE cruelty_report (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    reporter_type VARCHAR(50),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(20),
    report_date DATETIME,
    location TEXT,
    description_notes TEXT,
    evidence_photos TEXT,
    inv_start_date DATETIME,
    inv_end_date DATETIME,
    inv_findings TEXT,
    action_taken TEXT,
    inv_status ENUM('Received','Under Investigation','Resolved'),
    is_active TINYINT(1) DEFAULT 1,
    severity VARCHAR(10),
    assigned_investigator INT
);

-- Donation
CREATE TABLE donation (
    donation_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    campaign_id INT,
    animal_id INT,
    donation_date DATE,
    donation_amount DECIMAL(10,2),
    donation_type VARCHAR(50),
    payment_method VARCHAR(50),
    receipt_issued TINYINT,
    acknowledgement_status VARCHAR(50),
    pledge_frequency VARCHAR(50),
    next_charge_date VARCHAR(50),
    end_after_occurrences VARCHAR(50),
    is_active TINYINT(1) DEFAULT 1,
    flagged TINYINT(1)
);

-- Events
CREATE TABLE events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start DATETIME,
    end DATETIME,
    type VARCHAR(50),
    created_by VARCHAR(100),
    is_deleted TINYINT(1) DEFAULT 0,
    deleted_at DATETIME
);

-- Login Attempts
CREATE TABLE login_attempts (
    attempt_id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100),
    attempt_time DATETIME,
    success TINYINT(1)
);

-- Log Trails
CREATE TABLE logtrails (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userid VARCHAR(100),
    comment VARCHAR(20),
    attempttime DATETIME
);

-- Medical Procedure
CREATE TABLE medical_procedure (
    procedure_id INT AUTO_INCREMENT PRIMARY KEY,
    animal_id INT,
    user_id INT,
    procedure_type VARCHAR(20),
    date_performed DATETIME,
    notes VARCHAR(200),
    health_status VARCHAR(45),
    procedure_status VARCHAR(50),
    is_active TINYINT(1)
);

-- Messages
CREATE TABLE messages (
    message_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_id INT,
    receiver_id INT,
    message TEXT,
    is_read TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    urgency ENUM('Low','Medium','High'),
    report_id INT,
    parent_message_id INT,
    animal_id INT
);

-- Notification
CREATE TABLE notification (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    message TEXT,
    notification_type VARCHAR(50),
    created_at DATETIME,
    is_read TINYINT(1) DEFAULT 0,
    read_status VARCHAR(20),
    is_active TINYINT(1) DEFAULT 1
);

-- System Logs
CREATE TABLE system_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    password VARCHAR(255),
    time DATETIME,
    is_active TINYINT(1) DEFAULT 1
);

-- Volunteer Activity
CREATE TABLE volunteer_activity (
    activity_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    animal_id INT,
    activity_type VARCHAR(50),
    start_time DATETIME,
    end_time DATETIME,
    status VARCHAR(50),
    assigned_by VARCHAR(100),
    activity_notes TEXT,
    is_active TINYINT(1),
    duration_seconds INT,
    is_read VARCHAR(10),
    approved_at DATETIME,
    planned_start_time DATETIME,
    planned_end_time DATETIME,
    rejection_reason VARCHAR(255),
    actual_start_time DATETIME,
    actual_end_time DATETIME
);

-- Volunteer Campaign
CREATE TABLE volunteer_campaign (
    volunteer_id INT,
    campaign_id INT,
    role VARCHAR(100),
    hours_contributed INT,
    status VARCHAR(50),
    PRIMARY KEY (volunteer_id, campaign_id)
);

-- Volunteer Participation
CREATE TABLE volunteer_participation (
    participation_id INT AUTO_INCREMENT PRIMARY KEY,
    activity_id INT,
    user_id INT,
    animal_id INT,
    participation_status VARCHAR(50),
    feedback TEXT,
    is_active TINYINT(1)
);

-- Foreign Key Constraints
-- Adoption
ALTER TABLE adoption
  ADD CONSTRAINT fk_adoption_user FOREIGN KEY (user_id) REFERENCES users(user_id),
  ADD CONSTRAINT fk_adoption_animal FOREIGN KEY (animal_id) REFERENCES animal(animal_id);

-- Animal
ALTER TABLE animal
  ADD CONSTRAINT fk_animal_kennel FOREIGN KEY (kennel_id) REFERENCES kennel(kennel_id);

-- Cruelty Report
ALTER TABLE cruelty_report
  ADD CONSTRAINT fk_report_user FOREIGN KEY (user_id) REFERENCES users(user_id);

-- Donation
ALTER TABLE donation
  ADD CONSTRAINT fk_donation_user FOREIGN KEY (user_id) REFERENCES users(user_id),
  ADD CONSTRAINT fk_donation_campaign FOREIGN KEY (campaign_id) REFERENCES campaign(campaign_id),
  ADD CONSTRAINT fk_donation_animal FOREIGN KEY (animal_id) REFERENCES animal(animal_id);

-- Kennel
ALTER TABLE kennel
  ADD CONSTRAINT fk_kennel_user FOREIGN KEY (user_id) REFERENCES users(user_id);

-- Medical Procedure
ALTER TABLE medical_procedure
  ADD CONSTRAINT fk_procedure_animal FOREIGN KEY (animal_id) REFERENCES animal(animal_id),
  ADD CONSTRAINT fk_procedure_user FOREIGN KEY (user_id) REFERENCES users(user_id);

-- Messages
ALTER TABLE messages
  ADD CONSTRAINT fk_msg_sender FOREIGN KEY (sender_id) REFERENCES users(user_id),
  ADD CONSTRAINT fk_msg_receiver FOREIGN KEY (receiver_id) REFERENCES users(user_id),
  ADD CONSTRAINT fk_msg_report FOREIGN KEY (report_id) REFERENCES cruelty_report(report_id),
  ADD CONSTRAINT fk_msg_animal FOREIGN KEY (animal_id) REFERENCES animal(animal_id);

-- Notification
ALTER TABLE notification
  ADD CONSTRAINT fk_notification_user FOREIGN KEY (user_id) REFERENCES users(user_id);

-- Volunteer Activity
ALTER TABLE volunteer_activity
  ADD CONSTRAINT fk_activity_user FOREIGN KEY (user_id) REFERENCES users(user_id),
  ADD CONSTRAINT fk_activity_animal FOREIGN KEY (animal_id) REFERENCES animal(animal_id);

-- Volunteer Campaign
ALTER TABLE volunteer_campaign
  ADD CONSTRAINT fk_volunteer_campaign_user FOREIGN KEY (volunteer_id) REFERENCES users(user_id),
  ADD CONSTRAINT fk_volunteer_campaign_campaign FOREIGN KEY (campaign_id) REFERENCES campaign(campaign_id);

-- Volunteer Participation
ALTER TABLE volunteer_participation
  ADD CONSTRAINT fk_participation_activity FOREIGN KEY (activity_id) REFERENCES volunteer_activity(activity_id),
  ADD CONSTRAINT fk_participation_user FOREIGN KEY (user_id) REFERENCES users(user_id),
  ADD CONSTRAINT fk_participation_animal FOREIGN KEY (animal_id) REFERENCES animal(animal_id);