-- STORED PROCEDURES

-- ================================
-- User Table Stored Procedures
-- ================================
DELIMITER //

-- Create a new user account
CREATE PROCEDURE CreateUser(
	IN username VARCHAR(45),
    IN password VARCHAR(45),
    IN role VARCHAR(20),
    IN email VARCHAR(255),
    IN security_question VARCHAR(100),
    IN security_answer VARCHAR(100),
    IN person_id INT
)
BEGIN
	INSERT INTO user (username, password, role, email, security_question, security_answer, person_id)
    VALUES (username, password, role, email, security_question, security_answer, person_id);
END //

-- Fetch all user accounts
CREATE PROCEDURE FetchAllUsers()
BEGIN
    SELECT * FROM user;
END //

-- Fetch user details by username
CREATE PROCEDURE FetchUserDetails(
    IN username VARCHAR(45)
)
BEGIN
    SELECT * FROM user WHERE username = username;
END //

-- Update user information e.g., password, email, or role)
CREATE PROCEDURE UpdateUser(
    IN username VARCHAR(45),
    IN new_password VARCHAR(45),
    IN new_email VARCHAR(255),
    IN new_role VARCHAR(20)
)
BEGIN
    UPDATE user
    SET password = new_password, email = new_email, role = new_role
    WHERE username = username;
END //

-- Deactivate a user account
CREATE PROCEDURE DeactivateUser(
    IN username VARCHAR(45)
)
BEGIN
    UPDATE user SET account_status = 'Inactive' WHERE username = username;
END //

-- Reactivate a deactivated user account
CREATE PROCEDURE ReactivateUser(
    IN username VARCHAR(45)
)
BEGIN
    UPDATE user SET account_status = 'Active' WHERE username = username;
END //

-- Fetch all inactive user accounts
CREATE PROCEDURE FetchInactiveUsers()
BEGIN
    SELECT * FROM user WHERE account_status = 'Inactive';
END //

-- Reset the password and security question for a user
CREATE PROCEDURE ResetPassword(
    IN username VARCHAR(45),
    IN new_password VARCHAR(45),
    IN new_security_question VARCHAR(100),
    IN new_security_answer VARCHAR(100)
)
BEGIN
    UPDATE user
    SET password = new_password, security_question = new_security_question, security_answer = new_security_answer
    WHERE username = username;
END //
DELIMITER ;

-- ================================
-- Roles Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new role
CREATE PROCEDURE AddRole(
    IN role_name VARCHAR(45),
    IN description VARCHAR(255)
)
BEGIN
    INSERT INTO roles (role_name, description) VALUES (role_name, description);
END //

-- Fetch all roles
CREATE PROCEDURE FetchAllRoles()
BEGIN
    SELECT * FROM roles;
END //

-- Fetch role details by role_name
CREATE PROCEDURE FetchRoleDetails(
    IN role_name VARCHAR(45)
)
BEGIN
    SELECT * FROM roles WHERE role_name = role_name;
END //

-- Update role description by role_name
CREATE PROCEDURE UpdateRole(
    IN role_name VARCHAR(45),
    IN new_description VARCHAR(255)
)
BEGIN
    UPDATE roles SET description = new_description WHERE role_name = role_name;
END //

-- Delete a role by role_name
CREATE PROCEDURE DeleteRole(
    IN role_name VARCHAR(45)
)
BEGIN
    DELETE FROM roles WHERE role_name = role_name;
END //

-- Fetch roles not assigned to any users
CREATE PROCEDURE FetchUnassignedRoles()
BEGIN
    SELECT r.*
    FROM roles r
    LEFT JOIN user_has_roles ur ON r.role_name = ur.role_name
    WHERE ur.role_name IS NULL;
END //
DELIMITER ;

-- ================================
-- Permissions Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new permission
CREATE PROCEDURE AddPermission(
    IN permission_name VARCHAR(100),
    IN permission_type VARCHAR(45),
    IN description VARCHAR(255)
)
BEGIN
    INSERT INTO permissions (permission_name, permission_type, description)
    VALUES (permission_name, permission_type, description);
END //

-- Fetch all permissions
CREATE PROCEDURE FetchAllPermissions()
BEGIN
    SELECT * FROM permissions;
END //

-- Fetch permission details by permission_name and permission_type
CREATE PROCEDURE FetchPermissionDetails(
    IN permission_name VARCHAR(100),
    IN permission_type VARCHAR(45)
)
BEGIN
    SELECT * FROM permissions
    WHERE permission_name = permission_name AND permission_type = permission_type;
END //

-- Update a permission’s description by permission_name and permission_type
CREATE PROCEDURE UpdatePermission(
    IN permission_name VARCHAR(100),
    IN permission_type VARCHAR(45),
    IN new_description VARCHAR(255)
)
BEGIN
    UPDATE permissions
    SET description = new_description
    WHERE permission_name = permission_name AND permission_type = permission_type;
END //

-- Delete a permission by permission_name and permission_type
CREATE PROCEDURE DeletePermission(
    IN permission_name VARCHAR(100),
    IN permission_type VARCHAR(45)
)
BEGIN
    DELETE FROM permissions
    WHERE permission_name = permission_name AND permission_type = permission_type;
END //

-- Fetch permissions not assigned to any roles
CREATE PROCEDURE FetchUnassignedPermissions()
BEGIN
    SELECT p.*
    FROM permissions p
    LEFT JOIN role_has_permissions rp ON p.permission_name = rp.permission_name
    WHERE rp.permission_name IS NULL;
END //

DELIMITER ;

-- ================================
-- Roles has Permissions Table Stored Procedures
-- ================================
DELIMITER //

-- Assign a permission to a role
CREATE PROCEDURE AssignPermissionToRole(
    IN role_name VARCHAR(45),
    IN permission_name VARCHAR(100),
    IN permission_type VARCHAR(45)
)
BEGIN
    INSERT INTO role_has_permissions (role_name, permission_name, permission_type)
    VALUES (role_name, permission_name, permission_type);
END //

-- Fetch all permissions assigned to a role
CREATE PROCEDURE FetchPermissionsByRole(
    IN role_name VARCHAR(45)
)
BEGIN
    SELECT rp.permission_name, rp.permission_type
    FROM role_has_permissions rp
    WHERE rp.role_name = role_name;
END //

-- Remove a permission from a role
CREATE PROCEDURE RemovePermissionFromRole(
    IN role_name VARCHAR(45),
    IN permission_name VARCHAR(100),
    IN permission_type VARCHAR(45)
)
BEGIN
    DELETE FROM role_has_permissions
    WHERE role_name = role_name AND permission_name = permission_name AND permission_type = permission_type;
END //

DELIMITER ;

-- ================================
-- User has Roles Table Stored Procedures
-- ================================
DELIMITER //

-- Assign a role to a user
CREATE PROCEDURE AssignRoleToUser(
    IN username VARCHAR(45),
    IN role_name VARCHAR(45)
)
BEGIN
    INSERT INTO user_has_roles (username, role_name)
    VALUES (username, role_name);
END //

-- Fetch all roles assigned to a user
CREATE PROCEDURE FetchRolesByUser(
    IN username VARCHAR(45)
)
BEGIN
    SELECT ur.role_name
    FROM user_has_roles ur
    WHERE ur.username = username;
END //

-- Remove a role from a user
CREATE PROCEDURE RemoveRoleFromUser(
    IN username VARCHAR(45),
    IN role_name VARCHAR(45)
)
BEGIN
    DELETE FROM user_has_roles
    WHERE username = username AND role_name = role_name;
END //

DELIMITER ;

-- ================================
-- Department Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new department
CREATE PROCEDURE AddDepartment(
    IN department_name VARCHAR(45),
    IN description VARCHAR(255),
    IN location VARCHAR(100)
)
BEGIN
    INSERT INTO department (department_name, description, location)
    VALUES (department_name, description, location);
END //

-- Fetch all departments
CREATE PROCEDURE FetchAllDepartments()
BEGIN
    SELECT * FROM department;
END //

-- Fetch department details by department_id
CREATE PROCEDURE FetchDepartmentDetails(
    IN department_id INT
)
BEGIN
    SELECT * FROM department WHERE department_id = department_id;
END //

-- Update a department’s details by department_id
CREATE PROCEDURE UpdateDepartment(
    IN department_id INT,
    IN new_name VARCHAR(45),
    IN new_description VARCHAR(255),
    IN new_location VARCHAR(100)
)
BEGIN
    UPDATE department
    SET department_name = new_name, description = new_description, location = new_location
    WHERE department_id = department_id;
END //

-- Delete a department by department_id
CREATE PROCEDURE DeleteDepartment(
    IN department_id INT
)
BEGIN
    DELETE FROM department WHERE department_id = department_id;
END //

DELIMITER ;

-- ================================
-- Professional Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new professional (Nurse or Physician)
CREATE PROCEDURE AddProfessional(
    IN person_id INT,
    IN professional_type ENUM('Nurse', 'Physician'),
    IN license_number VARCHAR(25),
    IN rank_name VARCHAR(50),
    IN department_id INT,
    IN areas_of_expertise TEXT,
    IN start_date DATE
)
BEGIN
    INSERT INTO professional (person_id, professional_type, license_number, rank_name, department_id, areas_of_expertise, start_date)
    VALUES (person_id, professional_type, license_number, rank_name, department_id, areas_of_expertise, start_date);
END //

-- Fetch all professionals
CREATE PROCEDURE FetchAllProfessionals()
BEGIN
    SELECT * FROM professional;
END //

-- Fetch professionals by department
CREATE PROCEDURE FetchProfessionalsByDepartment(
    IN department_id INT
)
BEGIN
    SELECT * FROM professional WHERE department_id = department_id;
END //

-- Fetch professionals by professional_type
CREATE PROCEDURE FetchProfessionalsByType(
    IN professional_type ENUM('Nurse', 'Physician')
)
BEGIN
    SELECT * FROM professional WHERE professional_type = professional_type;
END //

-- Update professional information by professional_id
CREATE PROCEDURE UpdateProfessional(
    IN professional_id INT,
    IN new_license_number VARCHAR(25),
    IN new_rank_name VARCHAR(50),
    IN new_department_id INT,
    IN new_areas_of_expertise TEXT,
    IN new_start_date DATE
)
BEGIN
    UPDATE professional
    SET license_number = new_license_number, 
        rank_name = new_rank_name,
        department_id = new_department_id,
        areas_of_expertise = new_areas_of_expertise,
        start_date = new_start_date
    WHERE professional_id = professional_id;
END //

-- Delete a professional by professional_id
CREATE PROCEDURE DeleteProfessional(
    IN professional_id INT
)
BEGIN
    DELETE FROM professional WHERE professional_id = professional_id;
END //

-- Fetch all professionals hired within a specific date range
CREATE PROCEDURE FetchProfessionalsByDateRange(
    IN start_date DATE,
    IN end_date DATE
)
BEGIN
    SELECT * FROM professional
    WHERE start_date BETWEEN start_date AND end_date;
END //

-- ================================
-- Patient Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new patient
CREATE PROCEDURE AddPatient(
    IN person_id INT,
    IN primary_care_physician INT,
    IN allergies TEXT,
    IN current_medications TEXT
)
BEGIN
    INSERT INTO patient (person_id, primary_care_physician, allergies, current_medications)
    VALUES (person_id, primary_care_physician, allergies, current_medications);
END //

-- Fetch all patients
CREATE PROCEDURE FetchAllPatients()
BEGIN
    SELECT * FROM patient;
END //

-- Fetch patient details by patient_id
CREATE PROCEDURE FetchPatientDetails(
    IN patient_id INT
)
BEGIN
    SELECT p.*, pe.first_name, pe.last_name, pe.date_of_birth
    FROM patient p
    JOIN person pe ON p.person_id = pe.person_id
    WHERE p.patient_id = patient_id;
END //

-- Fetch a patient’s assigned primary care physician
CREATE PROCEDURE FetchPatientPhysician(
    IN patient_id INT
)
BEGIN
    SELECT p.primary_care_physician, pr.*
    FROM patient p
    JOIN professional pr ON p.primary_care_physician = pr.professional_id
    WHERE p.patient_id = patient_id;
END //

-- Update patient information by patient_id
CREATE PROCEDURE UpdatePatient(
    IN patient_id INT,
    IN new_primary_care_physician INT,
    IN new_allergies TEXT,
    IN new_current_medications TEXT
)
BEGIN
    UPDATE patient
    SET primary_care_physician = new_primary_care_physician,
        allergies = new_allergies,
        current_medications = new_current_medications
    WHERE patient_id = patient_id;
END //

-- Delete a patient by patient_id
CREATE PROCEDURE DeletePatient(
    IN patient_id INT
)
BEGIN
    DELETE FROM patient WHERE patient_id = patient_id;
END //

-- Fetch patients assigned to a specific primary care physician
CREATE PROCEDURE FetchPatientsByPhysician(
    IN primary_care_physician INT
)
BEGIN
    SELECT * FROM patient
    WHERE primary_care_physician = primary_care_physician;
END //

-- Fetch all patients who have not had any appointments within a specified time period
CREATE PROCEDURE FetchInactivePatients(
    IN start_date DATE,
    IN end_date DATE
)
BEGIN
    SELECT p.*
    FROM patient p
    LEFT JOIN appointment a ON p.patient_id = a.patient_id
    WHERE a.appointment_id IS NULL OR a.appointment_time NOT BETWEEN start_date AND end_date;
END //

DELIMITER ;

-- ================================
-- Medial History Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new medical history record for a patient
CREATE PROCEDURE AddMedicalHistory(
    IN patient_id INT,
    IN history_date DATE,
    IN past_surgeries TEXT,
    IN chronic_conditions TEXT,
    IN family_medical_history TEXT,
    IN additional_notes TEXT
)
BEGIN
    INSERT INTO medical_history (patient_id, history_date, past_surgeries, chronic_conditions, family_medical_history, additional_notes)
    VALUES (patient_id, history_date, past_surgeries, chronic_conditions, family_medical_history, additional_notes);
END //

-- Fetch all medical history records
CREATE PROCEDURE FetchAllMedicalHistory()
BEGIN
    SELECT * FROM medical_history;
END //

-- Fetch medical history for a specific patient by patient_id
CREATE PROCEDURE FetchMedicalHistoryByPatient(
    IN patient_id INT
)
BEGIN
    SELECT * FROM medical_history
    WHERE patient_id = patient_id;
END //

-- Fetch the latest medical history record for a specific patient
CREATE PROCEDURE FetchLatestMedicalHistory(
    IN patient_id INT
)
BEGIN
    SELECT * FROM medical_history
    WHERE patient_id = patient_id
    ORDER BY history_date DESC
    LIMIT 1;
END //

-- Update a specific medical history record by medical_history_id
CREATE PROCEDURE UpdateMedicalHistory(
    IN medical_history_id INT,
    IN new_history_date DATE,
    IN new_past_surgeries TEXT,
    IN new_chronic_conditions TEXT,
    IN new_family_medical_history TEXT,
    IN new_additional_notes TEXT
)
BEGIN
    UPDATE medical_history
    SET history_date = new_history_date,
        past_surgeries = new_past_surgeries,
        chronic_conditions = new_chronic_conditions,
        family_medical_history = new_family_medical_history,
        additional_notes = new_additional_notes
    WHERE medical_history_id = medical_history_id;
END //

-- Delete a medical history record by medical_history_id
CREATE PROCEDURE DeleteMedicalHistory(
    IN medical_history_id INT
)
BEGIN
    DELETE FROM medical_history WHERE medical_history_id = medical_history_id;
END //

-- Fetch all patients with a specific chronic condition or surgical history
CREATE PROCEDURE FetchPatientsByConditionOrSurgery(
    IN chronic_condition TEXT,
    IN surgery TEXT
)
BEGIN
    SELECT p.*
    FROM patient p
    JOIN medical_history mh ON p.patient_id = mh.patient_id
    WHERE mh.chronic_conditions LIKE CONCAT('%', chronic_condition, '%')
       OR mh.past_surgeries LIKE CONCAT('%', surgery, '%');
END //

DELIMITER ;

-- ================================
-- Classification Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new classification
CREATE PROCEDURE AddClassification(
    IN classification_name VARCHAR(50),
    IN description VARCHAR(255)
)
BEGIN
    INSERT INTO classification (classification_name, description)
    VALUES (classification_name, description);
END //

-- Fetch all classifications
CREATE PROCEDURE FetchAllClassifications()
BEGIN
    SELECT * FROM classification;
END //

-- Fetch all professionals with a specific classification
CREATE PROCEDURE FetchProfessionalsByClassification(
    IN classification_name VARCHAR(50)
)
BEGIN
    SELECT p.*
    FROM professional p
    JOIN professional_has_classification pc ON p.professional_id = pc.professional_id
    WHERE pc.classification_name = classification_name;
END //

-- Fetch classification details by classification_name
CREATE PROCEDURE FetchClassificationDetails(
    IN classification_name VARCHAR(50)
)
BEGIN
    SELECT * FROM classification WHERE classification_name = classification_name;
END //

-- Update classification details by classification_name
CREATE PROCEDURE UpdateClassification(
    IN classification_name VARCHAR(50),
    IN new_description VARCHAR(255)
)
BEGIN
    UPDATE classification
    SET description = new_description
    WHERE classification_name = classification_name;
END //

-- Delete a classification by classification_name
CREATE PROCEDURE DeleteClassification(
    IN classification_name VARCHAR(50)
)
BEGIN
    DELETE FROM classification WHERE classification_name = classification_name;
END //

DELIMITER ;

-- ================================
-- Specialization Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new specialization
CREATE PROCEDURE AddSpecialization(
    IN specialization_name VARCHAR(50),
    IN description VARCHAR(255)
)
BEGIN
    INSERT INTO specialization (specialization_name, description)
    VALUES (specialization_name, description);
END //

-- Fetch all specializations
CREATE PROCEDURE FetchAllSpecializations()
BEGIN
    SELECT * FROM specialization;
END //

-- Fetch all professionals with a specific specialization
CREATE PROCEDURE FetchProfessionalsBySpecialization(
    IN specialization_name VARCHAR(50)
)
BEGIN
    SELECT p.*
    FROM professional p
    JOIN professional_has_specialization ps ON p.professional_id = ps.professional_id
    WHERE ps.specialization_name = specialization_name;
END //

-- Fetch specialization details by specialization_name
CREATE PROCEDURE FetchSpecializationDetails(
    IN specialization_name VARCHAR(50)
)
BEGIN
    SELECT * FROM specialization WHERE specialization_name = specialization_name;
END //

-- Update specialization details by specialization_name
CREATE PROCEDURE UpdateSpecialization(
    IN specialization_name VARCHAR(50),
    IN new_description VARCHAR(255)
)
BEGIN
    UPDATE specialization
    SET description = new_description
    WHERE specialization_name = specialization_name;
END //

-- Delete a specialization by specialization_name
CREATE PROCEDURE DeleteSpecialization(
    IN specialization_name VARCHAR(50)
)
BEGIN
    DELETE FROM specialization WHERE specialization_name = specialization_name;
END //

DELIMITER ;

-- ================================
-- Professional has Classification Table Stored Procedures
-- ================================
DELIMITER //

-- Assign a classification to a professional
CREATE PROCEDURE AssignClassificationToProfessional(
    IN professional_id INT,
    IN classification_name VARCHAR(50),
    IN start_date DATE,
    IN notes TEXT
)
BEGIN
    INSERT INTO professional_has_classification (professional_id, classification_name, start_date, notes)
    VALUES (professional_id, classification_name, start_date, notes);
END //

-- Fetch all classifications assigned to a professional
CREATE PROCEDURE FetchClassificationsByProfessional(
    IN professional_id INT
)
BEGIN
    SELECT pc.classification_name, pc.start_date, pc.notes
    FROM professional_has_classification pc
    WHERE pc.professional_id = professional_id;
END //

-- Remove a classification from a professional
CREATE PROCEDURE RemoveClassificationFromProfessional(
    IN professional_id INT,
    IN classification_name VARCHAR(50)
)
BEGIN
    DELETE FROM professional_has_classification
    WHERE professional_id = professional_id AND classification_name = classification_name;
END //

DELIMITER ;

-- ================================
-- Professional has Specialization Table Stored Procedures
-- ================================
DELIMITER //

-- Assign a specialization to a professional
CREATE PROCEDURE AssignSpecializationToProfessional(
    IN professional_id INT,
    IN specialization_name VARCHAR(50),
    IN certification_date DATE,
    IN expiry_date DATE,
    IN notes TEXT
)
BEGIN
    INSERT INTO professional_has_specialization (professional_id, specialization_name, certification_date, expiry_date, notes)
    VALUES (professional_id, specialization_name, certification_date, expiry_date, notes);
END //

-- Fetch all specializations assigned to a professional
CREATE PROCEDURE FetchSpecializationsByProfessional(
    IN professional_id INT
)
BEGIN
    SELECT ps.specialization_name, ps.certification_date, ps.expiry_date, ps.notes
    FROM professional_has_specialization ps
    WHERE ps.professional_id = professional_id;
END //

-- Remove a specialization from a professional
CREATE PROCEDURE RemoveSpecializationFromProfessional(
    IN professional_id INT,
    IN specialization_name VARCHAR(50)
)
BEGIN
    DELETE FROM professional_has_specialization
    WHERE professional_id = professional_id AND specialization_name = specialization_name;
END //

DELIMITER ;

-- ================================
-- Nurse supports Physician Table Stored Procedures
-- ================================
DELIMITER //

-- Assign a nurse to support a physician
CREATE PROCEDURE AssignNurseToPhysician(
    IN nurse_id INT,
    IN physician_id INT,
    IN notes TEXT
)
BEGIN
    INSERT INTO nurse_supports_physician (nurse_id, physician_id, notes)
    VALUES (nurse_id, physician_id, notes);
END //

-- Fetch all nurses supporting a specific physician
CREATE PROCEDURE FetchNursesByPhysician(
    IN physician_id INT
)
BEGIN
    SELECT nsp.nurse_id, nsp.notes
    FROM nurse_supports_physician nsp
    WHERE nsp.physician_id = physician_id;
END //

-- Remove a nurse’s support assignment for a physician
CREATE PROCEDURE RemoveNurseFromPhysician(
    IN nurse_id INT,
    IN physician_id INT
)
BEGIN
    DELETE FROM nurse_supports_physician
    WHERE nurse_id = nurse_id AND physician_id = physician_id;
END //

DELIMITER ;


-- ================================
-- Appointment Table Stored Procedures
-- ================================
DELIMITER //

-- Schedule a new appointment
CREATE PROCEDURE ScheduleAppointment(
    IN patient_id INT,
    IN physician_id INT,
    IN visit_type VARCHAR(50),
    IN appointment_time DATETIME,
    IN department_id INT,
    IN reason_for_visit VARCHAR(255),
    IN additional_notes TEXT
)
BEGIN
    INSERT INTO appointment (patient_id, physician_id, visit_type, appointment_time, department_id, 
                             reason_for_visit, additional_notes, appointment_status, check_in_status, survey_status)
    VALUES (patient_id, physician_id, visit_type, appointment_time, department_id, reason_for_visit, 
            additional_notes, 'Scheduled', 'Pending', 'Pending');
END //

-- Fetch all appointments
CREATE PROCEDURE FetchAllAppointments()
BEGIN
    SELECT * FROM appointment;
END //

-- Fetch appointment details by appointment_id
CREATE PROCEDURE FetchAppointmentDetails(
    IN appointment_id INT
)
BEGIN
    SELECT * FROM appointment WHERE appointment_id = appointment_id;
END //

-- Update appointment details by appointment_id
CREATE PROCEDURE UpdateAppointment(
    IN appointment_id INT,
    IN new_appointment_time DATETIME,
    IN new_reason_for_visit VARCHAR(255),
    IN new_additional_notes TEXT
)
BEGIN
    UPDATE appointment
    SET appointment_time = new_appointment_time,
        reason_for_visit = new_reason_for_visit,
        additional_notes = new_additional_notes
    WHERE appointment_id = appointment_id;
END //

-- Cancel an appointment by setting appointment_status to Cancelled
CREATE PROCEDURE CancelAppointment(
    IN appointment_id INT
)
BEGIN
    UPDATE appointment
    SET appointment_status = 'Cancelled'
    WHERE appointment_id = appointment_id;
END //

-- Fetch appointments for a specific patient
CREATE PROCEDURE FetchAppointmentsForPatient(
    IN patient_id INT
)
BEGIN
    SELECT * FROM appointment WHERE patient_id = patient_id;
END //

-- Fetch appointments for a specific physician
CREATE PROCEDURE FetchAppointmentsForPhysician(
    IN physician_id INT
)
BEGIN
    SELECT * FROM appointment WHERE physician_id = physician_id;
END //

-- Fetch appointments for a specific physician on a specific day
CREATE PROCEDURE FetchAppointmentsForPhysicianOnDay(
    IN physician_id INT,
    IN appointment_date DATE
)
BEGIN
    SELECT * FROM appointment
    WHERE physician_id = physician_id AND DATE(appointment_time) = appointment_date;
END //

-- Fetch missed appointments (appointments in the past with appointment_status still Scheduled)
CREATE PROCEDURE FetchMissedAppointments()
BEGIN
    SELECT * FROM appointment
    WHERE appointment_time < NOW() AND appointment_status = 'Scheduled';
END //

-- Fetch appointments for a specific department on a specific day
CREATE PROCEDURE FetchAppointmentsForDepartmentOnDay(
    IN department_id INT,
    IN appointment_date DATE
)
BEGIN
    SELECT * FROM appointment
    WHERE department_id = department_id AND DATE(appointment_time) = appointment_date;
END //

-- Fetch appointments by appointment_status (e.g., Scheduled, Cancelled, Completed)
CREATE PROCEDURE FetchAppointmentsByStatus(
    IN appointment_status VARCHAR(20)
)
BEGIN
    SELECT * FROM appointment WHERE appointment_status = appointment_status;
END //

-- Fetch all appointments in a specific date range
CREATE PROCEDURE FetchAppointmentsByDateRange(
    IN start_date DATE,
    IN end_date DATE
)
BEGIN
    SELECT * FROM appointment
    WHERE appointment_time BETWEEN start_date AND end_date;
END //

DELIMITER ;

-- ================================
-- SOAP Table Stored Procedures
-- ================================
DELIMITER //

-- Create a SOAP record for an appointment
CREATE PROCEDURE CreateSOAP(
    IN appointment_id INT,
    IN patient_id INT,
    IN physician_id INT,
    IN nurse_id INT,
    IN subjective TEXT,
    IN objective TEXT,
    IN assessment TEXT,
    IN plan TEXT,
    IN follow_up_date DATE,
    IN additional_notes TEXT
)
BEGIN
    INSERT INTO soap (appointment_id, patient_id, physician_id, nurse_id, date_created, subjective, objective, assessment, plan, follow_up_date, additional_notes)
    VALUES (appointment_id, patient_id, physician_id, nurse_id, CURDATE(), subjective, objective, assessment, plan, follow_up_date, additional_notes);
END //

-- Fetch SOAP details for an appointment
CREATE PROCEDURE FetchSOAPByAppointment(
    IN appointment_id INT
)
BEGIN
    SELECT * FROM soap WHERE appointment_id = appointment_id;
END //

-- Fetch SOAP details for a specific patient across multiple appointments
CREATE PROCEDURE FetchSOAPByPatient(
    IN patient_id INT
)
BEGIN
    SELECT * FROM soap WHERE patient_id = patient_id;
END //

-- Update a SOAP record by appointment_id
CREATE PROCEDURE UpdateSOAP(
    IN appointment_id INT,
    IN new_subjective TEXT,
    IN new_objective TEXT,
    IN new_assessment TEXT,
    IN new_plan TEXT,
    IN new_follow_up_date DATE,
    IN new_additional_notes TEXT
)
BEGIN
    UPDATE soap
    SET subjective = new_subjective,
        objective = new_objective,
        assessment = new_assessment,
        plan = new_plan,
        follow_up_date = new_follow_up_date,
        additional_notes = new_additional_notes
    WHERE appointment_id = appointment_id;
END //

DELIMITER ;

-- ================================
-- Insurance Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new insurance policy
CREATE PROCEDURE AddInsurance(
    IN insurance_provider VARCHAR(100),
    IN policy_no VARCHAR(50),
    IN copay DECIMAL(10, 2),
    IN deductible DECIMAL(10, 2),
    IN coinsurance DECIMAL(5, 2),
    IN out_of_pocket_maximum DECIMAL(10, 2),
    IN insurance_policy_holder VARCHAR(100),
    IN relationship_to_policy_holder VARCHAR(50),
    IN policy_start_date DATE,
    IN policy_end_date DATE
)
BEGIN
    INSERT INTO insurance (insurance_provider, policy_no, copay, deductible, coinsurance, out_of_pocket_maximum, 
                           insurance_policy_holder, relationship_to_policy_holder, policy_start_date, policy_end_date)
    VALUES (insurance_provider, policy_no, copay, deductible, coinsurance, out_of_pocket_maximum, 
            insurance_policy_holder, relationship_to_policy_holder, policy_start_date, policy_end_date);
END //

-- Fetch all insurance policies
CREATE PROCEDURE FetchAllInsurance()
BEGIN
    SELECT * FROM insurance;
END //

-- Fetch insurance details by insurance_id
CREATE PROCEDURE FetchInsuranceDetails(
    IN insurance_id INT
)
BEGIN
    SELECT * FROM insurance WHERE insurance_id = insurance_id;
END //

-- Update insurance details by insurance_id
CREATE PROCEDURE UpdateInsurance(
    IN insurance_id INT,
    IN new_insurance_provider VARCHAR(100),
    IN new_policy_no VARCHAR(50),
    IN new_copay DECIMAL(10, 2),
    IN new_deductible DECIMAL(10, 2),
    IN new_coinsurance DECIMAL(5, 2),
    IN new_out_of_pocket_maximum DECIMAL(10, 2),
    IN new_policy_start_date DATE,
    IN new_policy_end_date DATE
)
BEGIN
    UPDATE insurance
    SET insurance_provider = new_insurance_provider,
        policy_no = new_policy_no,
        copay = new_copay,
        deductible = new_deductible,
        coinsurance = new_coinsurance,
        out_of_pocket_maximum = new_out_of_pocket_maximum,
        policy_start_date = new_policy_start_date,
        policy_end_date = new_policy_end_date
    WHERE insurance_id = insurance_id;
END //

-- Delete an insurance policy by insurance_id
CREATE PROCEDURE DeleteInsurance(
    IN insurance_id INT
)
BEGIN
    DELETE FROM insurance WHERE insurance_id = insurance_id;
END //

-- Fetch insurance policies that are about to expire within a specific date range
CREATE PROCEDURE FetchExpiringInsurance(
    IN start_date DATE,
    IN end_date DATE
)
BEGIN
    SELECT * FROM insurance
    WHERE policy_end_date BETWEEN start_date AND end_date;
END //

-- Fetch all patients covered under a specific insurance policy
CREATE PROCEDURE FetchPatientsByInsurance(
    IN insurance_id INT
)
BEGIN
    SELECT p.*
    FROM patient p
    JOIN patient_has_insurance phi ON p.patient_id = phi.patient_id
    WHERE phi.insurance_id = insurance_id;
END //

DELIMITER ;

-- ================================
-- Covered Services Table Stored Procedures
-- ================================
DELIMITER //

-- Add a new covered service
CREATE PROCEDURE AddCoveredService(
    IN service_name VARCHAR(100),
    IN description VARCHAR(255)
)
BEGIN
    INSERT INTO covered_services (service_name, description)
    VALUES (service_name, description);
END //

-- Fetch all covered services
CREATE PROCEDURE FetchAllCoveredServices()
BEGIN
    SELECT * FROM covered_services;
END //

-- Fetch service details by service_name
CREATE PROCEDURE FetchCoveredServiceDetails(
    IN service_name VARCHAR(100)
)
BEGIN
    SELECT * FROM covered_services WHERE service_name = service_name;
END //

-- Update service details by service_name
CREATE PROCEDURE UpdateCoveredService(
    IN service_name VARCHAR(100),
    IN new_description VARCHAR(255)
)
BEGIN
    UPDATE covered_services
    SET description = new_description
    WHERE service_name = service_name;
END //

-- Delete a service by service_name
CREATE PROCEDURE DeleteCoveredService(
    IN service_name VARCHAR(100)
)
BEGIN
    DELETE FROM covered_services WHERE service_name = service_name;
END //

-- Link a covered service to an insurance policy
CREATE PROCEDURE LinkServiceToInsurance(
    IN insurance_id INT,
    IN service_name VARCHAR(100)
)
BEGIN
    INSERT INTO insurance_has_covered_services (insurance_id, service_name)
    VALUES (insurance_id, service_name);
END //

-- Fetch all services covered by an insurance policy
CREATE PROCEDURE FetchServicesByInsurance(
    IN insurance_id INT
)
BEGIN
    SELECT cs.*
    FROM covered_services cs
    JOIN insurance_has_covered_services ihcs ON cs.service_name = ihcs.service_name
    WHERE ihcs.insurance_id = insurance_id;
END //

-- Remove a service from an insurance policy
CREATE PROCEDURE RemoveServiceFromInsurance(
    IN insurance_id INT,
    IN service_name VARCHAR(100)
)
BEGIN
    DELETE FROM insurance_has_covered_services
    WHERE insurance_id = insurance_id AND service_name = service_name;
END //

DELIMITER ;

-- ================================
-- Billing Table Stored Procedures
-- ================================
DELIMITER //

-- Create a new billing record
CREATE PROCEDURE AddBillingRecord(
    IN patient_id INT,
    IN insurance_id INT,
    IN total_amount DECIMAL(10, 2),
    IN amount_covered DECIMAL(10, 2),
    IN amount_owed DECIMAL(10, 2),
    IN payment_method VARCHAR(50),
    IN payment_status VARCHAR(50)
)
BEGIN
    INSERT INTO billing (patient_id, insurance_id, total_amount, amount_covered_by_insurance, 
                         amount_owed_by_patient, claim_submitted_date, payment_method, payment_status)
    VALUES (patient_id, insurance_id, total_amount, amount_covered, amount_owed, CURDATE(), payment_method, payment_status);
END //

-- Fetch all billing records
CREATE PROCEDURE FetchAllBillingRecords()
BEGIN
    SELECT * FROM billing;
END //

-- Fetch billing record details by billing_record_id
CREATE PROCEDURE FetchBillingDetails(
    IN billing_record_id INT
)
BEGIN
    SELECT * FROM billing WHERE billing_record_id = billing_record_id;
END //

-- Fetch all billing records for a specific patient_id
CREATE PROCEDURE FetchBillingByPatient(
    IN patient_id INT
)
BEGIN
    SELECT * FROM billing WHERE patient_id = patient_id;
END //

-- Update billing details by billing_record_id
CREATE PROCEDURE UpdateBillingRecord(
    IN billing_record_id INT,
    IN new_total_amount DECIMAL(10, 2),
    IN new_amount_covered DECIMAL(10, 2),
    IN new_amount_owed DECIMAL(10, 2),
    IN new_payment_status VARCHAR(50)
)
BEGIN
    UPDATE billing
    SET total_amount = new_total_amount,
        amount_covered_by_insurance = new_amount_covered,
        amount_owed_by_patient = new_amount_owed,
        payment_status = new_payment_status
    WHERE billing_record_id = billing_record_id;
END //

-- Delete a billing record by billing_record_id
CREATE PROCEDURE DeleteBillingRecord(
    IN billing_record_id INT
)
BEGIN
    DELETE FROM billing WHERE billing_record_id = billing_record_id;
END //

-- Fetch unpaid billing records (e.g., where payment_status = 'Pending')
CREATE PROCEDURE FetchUnpaidBillingRecords()
BEGIN
    SELECT * FROM billing WHERE payment_status = 'Pending';
END //

-- Fetch billing records within a specific date range
CREATE PROCEDURE FetchBillingByDateRange(
    IN start_date DATE,
    IN end_date DATE
)
BEGIN
    SELECT * FROM billing WHERE claim_submitted_date BETWEEN start_date AND end_date;
END //

-- Fetch total billing amounts for a specific patient across all records
CREATE PROCEDURE FetchTotalBillingByPatient(
    IN patient_id INT
)
BEGIN
    SELECT patient_id, SUM(total_amount) AS total_billed, SUM(amount_owed_by_patient) AS total_owed
    FROM billing
    WHERE patient_id = patient_id
    GROUP BY patient_id;
END //

DELIMITER ;



