-- Use the database
USE CS4400_project;

-- ===============================
-- Insert Sample Data for Address
-- ===============================
INSERT INTO address (street_address, city, state, postal_code)
VALUES 
('123 Elm Street', 'Springfield', 'IL', 62701),
('456 Oak Avenue', 'Lincoln', 'NE', 68508),
('789 Maple Drive', 'Austin', 'TX', 73301),
('101 Pine Street', 'Denver', 'CO', 80202),
('202 Birch Lane', 'Phoenix', 'AZ', 85001),
('303 Cedar Boulevard', 'Seattle', 'WA', 98101);

-- ===============================
-- Insert Sample Data for Person
-- ===============================
INSERT INTO person (first_name, last_name, date_of_birth, address_id, telephone_number, emergency_contact_first_name, emergency_contact_last_name, emergency_contact_number)
VALUES 
('John', 'Doe', '1990-05-15', NULL, '555-1234', 'Jane', 'Doe', '555-5678'),
('Alice', 'Smith', '1985-03-10', NULL, '555-8765', 'Bob', 'Smith', '555-4321'),
('Michael', 'Brown', '2000-07-20', NULL, '555-1357', 'Sarah', 'Brown', '555-2468'),
('Emma', 'Taylor', '1992-11-30', 4, '555-6789', 'Sophia', 'Taylor', '555-9876'),
('James', 'Wilson', '1988-02-15', 5, '555-7890', 'Linda', 'Wilson', '555-4567'),
('Olivia', 'Clark', '1995-06-25', 6, '555-2468', 'Noah', 'Clark', '555-1357'),
('Sophia', 'Brown', '1987-09-12', NULL, '555-1010', 'Ethan', 'Brown', '555-2020'),
('Liam', 'Johnson', '1990-03-15', NULL, '555-3030', 'Emma', 'Johnson', '555-4040');

-- ===============================
-- Insert Sample Data for Department
-- ===============================
INSERT INTO department (department_name, description, location)
VALUES
('Cardiology', 'Heart and vascular care', 'Building A'),
('Pediatrics', 'Child healthcare', 'Building B'),
('Oncology', 'Cancer care and research', 'Building C'),
('Neurology', 'Brain and nervous system care', 'Building D Section 3'),
('Emergency', 'Emergency and trauma care', 'Building E Room 101');

-- ===============================
-- Insert Sample Data for Professionals
-- ===============================
INSERT INTO professional (person_id, professional_type, license_number, rank_name, department_id, areas_of_expertise, start_date)
VALUES
(1, 'Physician', 'LIC123456', 'Attending Physician', 1, 'Cardiology, General Medicine', '2010-01-15'),
(2, 'Physician', 'LIC234567', 'Resident Physician', 2, 'Pediatrics', '2015-07-01'),
(3, 'Physician', 'LIC345678', 'Fellow Physician', 3, 'Oncology', '2018-03-20'),
(4, 'Nurse', 'NUR987654', 'Charge Nurse', 4, 'Neurological Care', '2012-10-20'),
(5, 'Nurse', 'NUR876543', 'Staff Nurse', 5, 'Emergency Care', '2018-08-15'),
(6, 'Physician', 'LIC456789', 'Senior Physician', 1, 'Interventional Cardiology', '2005-06-15'),
(7, 'Nurse', 'NUR543210', 'Charge Nurse', 4, 'Neurological Care', '2015-06-10'),
(8, 'Nurse', 'NUR654321', 'Charge Nurse', 5, 'Emergency Care', '2018-08-15');

-- ===============================
-- Insert Sample Data for Patient
-- ===============================
INSERT INTO patient (person_id, primary_care_physician, allergies, current_medications)
VALUES
(4, 1, 'None', 'Aspirin'),
(5, 2, 'Peanuts, Shellfish', 'Albuterol'),
(6, 3, 'Penicillin', 'Ibuprofen');

-- ===============================
-- Insert Sample Data for Appointment
-- ===============================
INSERT INTO appointment (patient_id, physician_id, visit_type, appointment_time, department_id, appointment_status, check_in_status, survey_status, reason_for_visit, rescheduled_from, additional_notes)
VALUES
(1, 1, 'Routine Checkup', '2024-03-10 09:30:00', 1, 'Scheduled', 'Pending', 'Pending', 'Annual follow-up for hypertension', NULL, 'N/A'),
(2, 2, 'Emergency Visit', '2024-03-12 14:00:00', 5, 'Scheduled', 'Pending', 'Pending', 'Asthma attack', NULL, 'Immediate attention needed'),
(3, 6, 'Consultation', '2024-03-15 11:00:00', 3, 'Rescheduled', 'Checked-In', 'Pending', 'Discussion of cancer treatment options', 2, 'Rescheduled due to physician unavailability');

-- ===============================
-- Insert Sample Data for Billing
-- ===============================
INSERT INTO billing (patient_id, insurance_id, total_amount, amount_covered_by_insurance, amount_owed_by_patient, claim_submitted_date, payment_method, payment_status)
VALUES
(1, NULL, 200.00, 150.00, 50.00, '2024-03-10', 'Credit Card', 'Paid'),
(2, NULL, 500.00, 400.00, 100.00, '2024-03-12', 'Insurance', 'Pending'),
(3, NULL, 1500.00, 1000.00, 500.00, '2024-03-15', 'Cash', 'Pending');

-- ===============================
-- Insert Sample Data for Classification
-- ===============================
INSERT INTO classification (classification_name, description)
VALUES ('Board Certified Cardiologist', 'Certified in cardiology by the board');

-- ===============================
-- Insert Sample Data for Specialization
-- ===============================
INSERT INTO specialization (specialization_name, description)
VALUES
('Interventional Cardiology', 'Specialized in advanced cardiology procedures'),
('Pediatric Oncology', 'Focuses on cancer treatment in children'),
('Neurotrauma', 'Care for traumatic brain and spinal cord injuries'),
('Emergency Medicine', 'Specialized in urgent and critical care'),
('General Surgery', 'Surgical procedures across all specialties');

-- ===============================
-- Insert Sample Data for Insurance
-- ===============================
INSERT INTO insurance (
    insurance_provider, 
    policy_no, 
    copay, 
    deductible, 
    coinsurance, 
    out_of_pocket_maximum, 
    insurance_policy_holder, 
    relationship_to_policy_holder, 
    policy_start_date, 
    policy_end_date
)
VALUES
('Blue Cross', 'BC123456', 25.00, 500.00, 20.00, 2000.00, 'John Doe', 'Self', '2023-01-01', '2024-12-31'),
('United Healthcare', 'UH654321', 30.00, 1000.00, 15.00, 3000.00, 'Alice Smith', 'Spouse', '2023-06-01', '2025-06-01'),
('Aetna', 'AE789012', 20.00, 750.00, 10.00, 1500.00, 'Michael Brown', 'Child', '2022-01-01', '2024-01-01'),
('Cigna', 'CI345678', 50.00, 1500.00, 25.00, 5000.00, 'Emma Taylor', 'Self', '2022-03-01', '2024-03-01'),
('Humana', 'HU098765', 40.00, 1200.00, 20.00, 4000.00, 'James Wilson', 'Parent', '2021-10-01', '2024-10-01'),
('Kaiser Permanente', 'KP567890', 35.00, 1000.00, 18.00, 3000.00, 'Olivia Clark', 'Sibling', '2023-05-01', '2025-05-01');
