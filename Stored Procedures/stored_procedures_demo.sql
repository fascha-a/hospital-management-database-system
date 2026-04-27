-- Use the database
USE CS4400_project;

-- Disable safe update mode temporarily
SET SQL_SAFE_UPDATES = 0;

-- ===================================
-- Demonstrating Stored Procedures
-- ===================================

-- 1. Add a new address
CALL AddAddress('100 Pine St', 'Denver', 'CO', 80202);

-- Verify the new address
SELECT * FROM address;

-- 2. Add a new person
CALL AddPerson('Emma', 'Taylor', '1992-11-30', NULL, '555-6789', 'Sophia', 'Taylor', '555-9876');

-- Verify the new person
SELECT * FROM person;

-- 3. Link an address to a person
CALL AddAddressToPerson(1, 1); -- Links address_id=1 to person_id=1

-- Verify the update
SELECT * FROM person WHERE person_id = 1;

-- 4. Fetch all addresses
CALL FetchAllAddresses();

-- 5. Fetch address by ID
CALL FetchAddressDetails(1);

-- 6. Fetch all persons
CALL FetchAllPersons();

-- 7. Fetch person details by ID
CALL FetchPersonDetails(2);

-- 8. Fetch address for a specific person
CALL FetchAddressForPerson(1);

-- 9. Add a new physician
CALL AddProfessional(4, 'Physician', 'LIC456789', 'Chief Physician', 1, 'Surgery, Emergency Care', '2005-06-15');

-- Verify the new physician
SELECT * FROM professional WHERE professional_type = 'Physician';

-- 10. Fetch all physicians
CALL FetchProfessionalsByType('Physician');

-- 11. Fetch physicians by department
CALL FetchProfessionalsByDepartment(1); -- Fetch physicians in department_id=1 (Cardiology)

-- 12. Update physician information
CALL UpdateProfessional(1, 'LIC654321', 'Senior Attending Physician', 2, 'Cardiology, Advanced Procedures', '2012-04-10');

-- Verify the update
SELECT * FROM professional WHERE professional_id = 1;

-- 13. Fetch all physicians hired within a specific date range
CALL FetchProfessionalsByDateRange('2010-01-01', '2020-01-01');

-- 14. Assign a classification to a physician
CALL AssignClassificationToProfessional(1, 'Board Certified Cardiologist', '2012-01-01', 'Completed board certification');

-- Verify classification assignment
SELECT * FROM professional_has_classification WHERE professional_id = 1;

-- 15. Assign a specialization to a physician
CALL AssignSpecializationToProfessional(1, 'Interventional Cardiology', '2014-05-01', '2024-05-01', 'Specialized training completed');

-- Verify specialization assignment
SELECT * FROM professional_has_specialization WHERE professional_id = 1;

-- 16. Fetch all specializations assigned to a physician
CALL FetchSpecializationsByProfessional(1);

-- 17. Fetch all classifications assigned to a physician
CALL FetchClassificationsByProfessional(1);

-- 18. Fetch nurses assigned to a specific physician
CALL FetchNursesByPhysician(1);

-- 19. Fetch all professionals in a specific rank
CALL FetchProfessionalsByRank('Charge Nurse');

-- 20. Fetch all appointments for a specific patient
CALL FetchAppointmentsForPatient(7);

-- 21. Fetch all patients with appointments within a date range
CALL FetchAppointmentsByDateRange('2024-01-01', '2024-12-31');

-- 22. Fetch unpaid billing records
CALL FetchUnpaidBillingRecords();

-- 23. Fetch all appointments for a specific physician on a specific day
CALL FetchAppointmentsForPhysicianOnDay(1, '2024-03-10');

-- 24. Fetch all services covered by a specific insurance policy
CALL FetchServicesByInsurance(1);

-- 25. Add a new nurse
CALL AddProfessional(5, 'Nurse', 'NUR654321', 'Junior Nurse', 4, 'Neurological Assistance', '2020-01-01');

-- Verify the new nurse
SELECT * FROM professional WHERE professional_type = 'Nurse';

-- 26. Fetch all nurses
CALL FetchProfessionalsByType('Nurse');

-- 27. Add a new billing record
CALL AddBillingRecord(2, 3, 300.00, 250.00, 50.00, 'Credit Card', 'Paid');

-- Verify the new billing record
SELECT * FROM billing WHERE patient_id = 7;

-- 28. Link an insurance policy to a patient
CALL LinkPatientToInsurance(2, 1, 'Yes');

-- Verify the link
SELECT * FROM patient_has_insurance WHERE patient_id = 2;

-- 29. Fetch all appointments for a department
CALL FetchAppointmentsForDepartmentOnDay(1, '2024-03-10');

-- 30. Fetch missed appointments
CALL FetchMissedAppointments();

-- 31. Remove a specialization from a physician
CALL RemoveSpecializationFromProfessional(1, 'Interventional Cardiology');

-- Verify removal
SELECT * FROM professional_has_specialization WHERE professional_id = 1;

-- 32. Remove a classification from a physician
CALL RemoveClassificationFromProfessional(1, 'Board Certified Cardiologist');

-- Verify removal
SELECT * FROM professional_has_classification WHERE professional_id = 1;

-- 33. Delete a physician
CALL DeleteProfessional(3); -- Deletes the physician with professional_id=3

-- Verify deletion
SELECT * FROM professional WHERE professional_id = 3;

-- Re-enable safe update mode
SET SQL_SAFE_UPDATES = 1;
