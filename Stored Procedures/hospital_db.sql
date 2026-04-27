-- Drop the schema if it exists to start fresh
DROP SCHEMA IF EXISTS `CS4400_project`;

-- Create the schema again
CREATE SCHEMA IF NOT EXISTS `CS4400_project`
DEFAULT CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;

-- Use the schema
USE `CS4400_project`;

-- Address Table
CREATE TABLE `CS4400_project`.`address` (
	address_id INT AUTO_INCREMENT PRIMARY KEY,
    street_address VARCHAR(255),
    city VARCHAR(45),
    state VARCHAR(15),
    postal_code INT
);

-- Person Table
CREATE TABLE `CS4400_project`.`person` (
	person_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL, 
    date_of_birth DATE,
    address_id INT, 
    telephone_number VARCHAR(15),
    emergency_contact_first_name VARCHAR(45),
    emergency_contact_last_name VARCHAR(45),
    emergency_contact_number VARCHAR(15),
    FOREIGN KEY (address_id) REFERENCES `CS4400_project`.`address`(address_id)
);

-- User Table
CREATE TABLE `CS4400_project`.`user` (
	username VARCHAR(45) PRIMARY KEY,
    password VARCHAR(45) NOT NULL, 
    role VARCHAR(20) NOT NULL, 
    email VARCHAR(255) NOT NULL, 
    security_question VARCHAR(100) NOT NULL, 
    security_answer VARCHAR(100) NOT NULL, 
    date_created DATETIME DEFAULT CURRENT_TIMESTAMP,
    last_login_date DATETIME DEFAULT NULL, 
    account_status VARCHAR(10) DEFAULT 'Active',
    person_id INT,
    FOREIGN KEY (person_id) REFERENCES `CS4400_project`.`person`(person_id)
);

-- Roles Table
CREATE TABLE `CS4400_project`.`roles` (
	role_name VARCHAR(45) PRIMARY KEY, 
    description VARCHAR(255)
);

-- Permissions Table
CREATE TABLE `CS4400_project`.`permissions` (
	permission_name VARCHAR(100),
    permission_type VARCHAR(45),
    description VARCHAR(255),
    PRIMARY KEY (permission_name, permission_type)
);

-- Role has Permissions Table
CREATE TABLE `CS4400_project`.`role_has_permissions` (
	role_name VARCHAR(45),
    permission_name VARCHAR(100),
    permission_type VARCHAR(45),
    PRIMARY KEY (role_name, permission_name, permission_type),
    FOREIGN KEY (role_name) REFERENCES `CS4400_project`.`roles`(role_name),
    FOREIGN KEY (permission_name, permission_type) REFERENCES `CS4400_project`.`permissions`(permission_name, permission_type)
);

-- User has Roles Table
CREATE TABLE `CS4400_project`.`user_has_roles` (
    username VARCHAR(45) NOT NULL,
    role_name VARCHAR(45) NOT NULL,
    PRIMARY KEY (username, role_name),
    FOREIGN KEY (username) REFERENCES `CS4400_project`.`user`(username) ON DELETE CASCADE,
    FOREIGN KEY (role_name) REFERENCES `CS4400_project`.`roles`(role_name) ON DELETE CASCADE
);

-- Department Table
CREATE TABLE `CS4400_project`.`department` (
	department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(45),
    description VARCHAR(255),
    location VARCHAR(100)
);

-- Professional Table
CREATE TABLE `CS4400_project`.`professional` (
    professional_id INT AUTO_INCREMENT PRIMARY KEY,
    person_id INT NOT NULL,
    professional_type ENUM('Nurse', 'Physician') NOT NULL,
    license_number VARCHAR(25) NOT NULL,
    rank_name VARCHAR(50),
    department_id INT,
    areas_of_expertise TEXT,
    start_date DATE,
    FOREIGN KEY (person_id) REFERENCES `CS4400_project`.`person`(person_id),
    FOREIGN KEY (department_id) REFERENCES `CS4400_project`.`department`(department_id)
);

-- Patient Table
CREATE TABLE `CS4400_project`.`patient` (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    person_id INT NOT NULL,
    primary_care_physician INT,
    allergies TEXT,
    current_medications TEXT,
    FOREIGN KEY (person_id) REFERENCES `CS4400_project`.`person`(person_id),
    FOREIGN KEY (primary_care_physician) REFERENCES `CS4400_project`.`professional`(professional_id)
);

-- Medical History Table
CREATE TABLE `CS4400_project`.`medical_history` (
	medical_history_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    history_date DATE,
    past_surgeries TEXT,
    chronic_conditions TEXT,
    family_medical_history TEXT, 
    additional_notes TEXT,
    FOREIGN KEY (patient_id) REFERENCES `CS4400_project`.`patient`(patient_id)
);

-- Classification Table
CREATE TABLE `CS4400_project`.`classification` (
	classification_name VARCHAR(50) PRIMARY KEY,
    description VARCHAR(255)
);

-- Specialization Table
CREATE TABLE `CS4400_project`.`specialization` (
    specialization_name VARCHAR(50) PRIMARY KEY,
    description VARCHAR(255)
);

-- Professional has Classification Table
CREATE TABLE `CS4400_project`.`professional_has_classification` (
    professional_id INT NOT NULL,
    classification_name VARCHAR(50) NOT NULL,
    start_date DATE,
    notes TEXT,
    PRIMARY KEY (professional_id, classification_name),
    FOREIGN KEY (professional_id) REFERENCES `CS4400_project`.`professional`(professional_id),
    FOREIGN KEY (classification_name) REFERENCES `CS4400_project`.`classification`(classification_name)
);

-- Professional has Specialization Table
CREATE TABLE `CS4400_project`.`professional_has_specialization` (
    professional_id INT NOT NULL,
    specialization_name VARCHAR(50) NOT NULL,
    certification_date DATE,
    expiry_date DATE,
    notes TEXT,
    PRIMARY KEY (professional_id, specialization_name),
    FOREIGN KEY (professional_id) REFERENCES `CS4400_project`.`professional`(professional_id),
    FOREIGN KEY (specialization_name) REFERENCES `CS4400_project`.`specialization`(specialization_name)
);

-- Nurse supports Physician Table
CREATE TABLE `CS4400_project`.`nurse_supports_physician` (
    physician_id INT NOT NULL,
    nurse_id INT NOT NULL,
    notes TEXT,
    PRIMARY KEY (physician_id, nurse_id),
    FOREIGN KEY (physician_id) REFERENCES `CS4400_project`.`professional`(professional_id),
    FOREIGN KEY (nurse_id) REFERENCES `CS4400_project`.`professional`(professional_id)
);

-- Appointment Table
CREATE TABLE `CS4400_project`.`appointment` (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    physician_id INT,
    visit_type VARCHAR(50),
    appointment_time DATETIME,
    department_id INT,
    appointment_status VARCHAR(20),
    check_in_status VARCHAR(20),
    survey_status VARCHAR(15),
    reason_for_visit VARCHAR(255),
    rescheduled_from INT,
    additional_notes TEXT,
    FOREIGN KEY (patient_id) REFERENCES `CS4400_project`.`patient`(patient_id),
    FOREIGN KEY (physician_id) REFERENCES `CS4400_project`.`professional`(professional_id),
    FOREIGN KEY (department_id) REFERENCES `CS4400_project`.`department`(department_id)
);

-- SOAP/After-Visit Summary Table
CREATE TABLE `CS4400_project`.`soap` (
    appointment_id INT NOT NULL,
    patient_id INT NOT NULL,
    physician_id INT,
    nurse_id INT,
    date_created DATE,
    subjective TEXT,
    objective TEXT,
    assessment TEXT,
    plan TEXT,
    follow_up_date DATE,
    additional_notes TEXT,
    PRIMARY KEY (appointment_id, patient_id),
    FOREIGN KEY (appointment_id) REFERENCES `CS4400_project`.`appointment`(appointment_id),
    FOREIGN KEY (patient_id) REFERENCES `CS4400_project`.`patient`(patient_id),
    FOREIGN KEY (physician_id) REFERENCES `CS4400_project`.`professional`(professional_id),
    FOREIGN KEY (nurse_id) REFERENCES `CS4400_project`.`professional`(professional_id)
);

-- Insurance Table
CREATE TABLE `CS4400_project`.`insurance` (
    insurance_id INT AUTO_INCREMENT PRIMARY KEY,
    insurance_provider VARCHAR(100) NOT NULL,
    policy_no VARCHAR(50) NOT NULL,
    copay DECIMAL(10, 2),
    deductible DECIMAL(10, 2),
    coinsurance DECIMAL(5, 2),
    out_of_pocket_maximum DECIMAL(10, 2),
    insurance_policy_holder VARCHAR(100),
    relationship_to_policy_holder VARCHAR(50),
    policy_start_date DATE,
    policy_end_date DATE
);

-- Patient has Insurance Table
CREATE TABLE `CS4400_project`.`patient_has_insurance` (
    patient_id INT NOT NULL,
    insurance_id INT NOT NULL,
    primary_insurance VARCHAR(3),
    PRIMARY KEY (patient_id, insurance_id),
    FOREIGN KEY (patient_id) REFERENCES `CS4400_project`.`patient`(patient_id),
    FOREIGN KEY (insurance_id) REFERENCES `CS4400_project`.`insurance`(insurance_id)
);

-- Covered Services Table
CREATE TABLE `CS4400_project`.`covered_services` (
    service_name VARCHAR(100) PRIMARY KEY,
    description VARCHAR(255)
);

-- Insurance has Covered Services Table
CREATE TABLE `CS4400_project`.`insurance_has_covered_services` (
    insurance_id INT NOT NULL,
    service_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (insurance_id, service_name),
    FOREIGN KEY (insurance_id) REFERENCES `CS4400_project`.`insurance`(insurance_id),
    FOREIGN KEY (service_name) REFERENCES `CS4400_project`.`covered_services`(service_name)
);

-- Billing Table
CREATE TABLE `CS4400_project`.`billing` (
    billing_record_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    insurance_id INT,
    total_amount DECIMAL(10, 2),
    amount_covered_by_insurance DECIMAL(10, 2),
    amount_owed_by_patient DECIMAL(10, 2),
    claim_submitted_date DATE,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES `CS4400_project`.`patient`(patient_id),
    FOREIGN KEY (insurance_id) REFERENCES `CS4400_project`.`insurance`(insurance_id)
);

