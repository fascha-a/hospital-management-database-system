SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema CS4400_project
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema CS4400_project
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `CS4400_project` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `CS4400_project` ;

-- -----------------------------------------------------
-- Table `CS4400_project`.`address`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`address` (
  `address_id` INT NOT NULL AUTO_INCREMENT,
  `street_address` VARCHAR(45) NOT NULL,
  `city` VARCHAR(45) NOT NULL,
  `state` VARCHAR(45) NOT NULL,
  `postal_code` INT NOT NULL,
  PRIMARY KEY (`address_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `CS4400_project`.`emergency_contact`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`emergency_contact` (
  `emergency_contact_id` INT NOT NULL AUTO_INCREMENT,
  `emergency_contact_first_name` VARCHAR(45) NOT NULL,
  `emergency_contact_last_name` VARCHAR(45) NOT NULL,
  `emergency_contact_number` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`emergency_contact_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `CS4400_project`.`person`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`person` (
  `person_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(45) NOT NULL,
  `last_name` VARCHAR(45) NOT NULL,
  `date_of_birth` VARCHAR(45) NOT NULL,
  `telephone_number` VARCHAR(15) NOT NULL,
  `email_address` VARCHAR(45) NOT NULL,
  `address_address_id` INT NOT NULL,
  `emergency_contact_emergency_contact_id` INT NOT NULL,
  PRIMARY KEY (`person_id`),
  INDEX `fk_person_address1_idx` (`address_address_id` ASC) VISIBLE,
  INDEX `fk_person_emergency_contact1_idx` (`emergency_contact_emergency_contact_id` ASC) VISIBLE,
  CONSTRAINT `fk_person_address1`
    FOREIGN KEY (`address_address_id`)
    REFERENCES `CS4400_project`.`address` (`address_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_person_emergency_contact1`
    FOREIGN KEY (`emergency_contact_emergency_contact_id`)
    REFERENCES `CS4400_project`.`emergency_contact` (`emergency_contact_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`roles`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`roles` (
  `role_name` VARCHAR(50) NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`role_name`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`account_creation`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`account_creation` (
  `username` VARCHAR(50) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `security_question` VARCHAR(255) NOT NULL,
  `security_answer` VARCHAR(255) NOT NULL,
  `date_created` DATE NOT NULL,
  `last_login_date` DATE NULL DEFAULT NULL,
  `account_status` VARCHAR(45) NOT NULL,
  `person_person_id` INT NOT NULL,
  `roles_role_name` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`username`),
  UNIQUE INDEX `password_UNIQUE` (`password` ASC) VISIBLE,
  UNIQUE INDEX `username_UNIQUE` (`username` ASC) VISIBLE,
  INDEX `fk_account_creation_person_idx` (`person_person_id` ASC) VISIBLE,
  INDEX `fk_account_creation_roles1_idx` (`roles_role_name` ASC) VISIBLE,
  CONSTRAINT `fk_account_creation_person`
    FOREIGN KEY (`person_person_id`)
    REFERENCES `CS4400_project`.`person` (`person_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_account_creation_roles1`
    FOREIGN KEY (`roles_role_name`)
    REFERENCES `CS4400_project`.`roles` (`role_name`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`physician`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`physician` (
  `physician_id` INT NOT NULL AUTO_INCREMENT,
  `person_person_id` INT NOT NULL,
  `medical_license_number` VARCHAR(45) NOT NULL,
  `areas_of_expertise` VARCHAR(255) NOT NULL,
  `start_date` DATE NOT NULL,
  `rank` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`physician_id`),
  INDEX `fk_physician_person1_idx` (`person_person_id` ASC) VISIBLE,
  CONSTRAINT `fk_physician_person1`
    FOREIGN KEY (`person_person_id`)
    REFERENCES `CS4400_project`.`person` (`person_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`patient`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`patient` (
  `patient_id` INT NOT NULL AUTO_INCREMENT,
  `person_person_id` INT NOT NULL,
  `physician_physician_id` INT NOT NULL,
  `medical_history` VARCHAR(255) NULL DEFAULT NULL,
  `allergies` VARCHAR(255) NULL DEFAULT NULL,
  `current_medication` VARCHAR(255) NULL DEFAULT NULL,
  PRIMARY KEY (`patient_id`),
  INDEX `fk_patient_person1_idx` (`person_person_id` ASC) VISIBLE,
  INDEX `fk_patient_physician1_idx` (`physician_physician_id` ASC) VISIBLE,
  CONSTRAINT `fk_patient_person1`
    FOREIGN KEY (`person_person_id`)
    REFERENCES `CS4400_project`.`person` (`person_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_patient_physician1`
    FOREIGN KEY (`physician_physician_id`)
    REFERENCES `CS4400_project`.`physician` (`physician_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`nurse`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`nurse` (
  `nurse_id` INT NOT NULL AUTO_INCREMENT,
  `person_person_id` INT NOT NULL,
  `nursing_license_number` VARCHAR(45) NOT NULL,
  `specializations` VARCHAR(255) NOT NULL,
  `start_date` DATE NOT NULL,
  `rank` VARCHAR(25) NOT NULL,
  `physician_physician_id` INT NOT NULL,
  PRIMARY KEY (`nurse_id`),
  INDEX `fk_nurse_person1_idx` (`person_person_id` ASC) VISIBLE,
  INDEX `fk_nurse_physician1_idx` (`physician_physician_id` ASC) VISIBLE,
  CONSTRAINT `fk_nurse_person1`
    FOREIGN KEY (`person_person_id`)
    REFERENCES `CS4400_project`.`person` (`person_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_nurse_physician1`
    FOREIGN KEY (`physician_physician_id`)
    REFERENCES `CS4400_project`.`physician` (`physician_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`department`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`department` (
  `department_id` INT NOT NULL AUTO_INCREMENT,
  `department_name` VARCHAR(45) NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  `location` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`department_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `CS4400_project`.`appointment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`appointment` (
  `appointment_id` INT NOT NULL AUTO_INCREMENT,
  `patient_patient_id` INT NOT NULL,
  `nurse_nurse_id` INT NOT NULL,
  `physician_physician_id` INT NOT NULL,
  `visit_type` VARCHAR(45) NOT NULL,
  `appointment_date` DATE NOT NULL,
  `appointment_time` DATETIME NOT NULL,
  `reason_for_visit` VARCHAR(45) NOT NULL,
  `appointment_status` VARCHAR(45) NOT NULL,
  `notes` VARCHAR(45) NULL,
  `department_department_id` INT NOT NULL,
  PRIMARY KEY (`appointment_id`, `department_department_id`),
  INDEX `fk_appointment_patient1_idx` (`patient_patient_id` ASC) VISIBLE,
  INDEX `fk_appointment_nurse1_idx` (`nurse_nurse_id` ASC) VISIBLE,
  INDEX `fk_appointment_physician1_idx` (`physician_physician_id` ASC) VISIBLE,
  INDEX `fk_appointment_department1_idx` (`department_department_id` ASC) VISIBLE,
  CONSTRAINT `fk_appointment_patient1`
    FOREIGN KEY (`patient_patient_id`)
    REFERENCES `CS4400_project`.`patient` (`patient_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_appointment_nurse1`
    FOREIGN KEY (`nurse_nurse_id`)
    REFERENCES `CS4400_project`.`nurse` (`nurse_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_appointment_physician1`
    FOREIGN KEY (`physician_physician_id`)
    REFERENCES `CS4400_project`.`physician` (`physician_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_appointment_department1`
    FOREIGN KEY (`department_department_id`)
    REFERENCES `CS4400_project`.`department` (`department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`insurance`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`insurance` (
  `insurance_id` INT NOT NULL AUTO_INCREMENT,
  `insurance_provider` VARCHAR(45) NOT NULL,
  `policy_number` INT NOT NULL,
  `copay` DECIMAL(45,0) NOT NULL,
  `deductible` DECIMAL(45,0) NOT NULL,
  `coinsurance` DECIMAL(45,0) NOT NULL,
  `out_of_pocket_max` DECIMAL(45,0) NOT NULL,
  `insurance_policy_holder` VARCHAR(45) NOT NULL,
  `relationship_to_insurance_policy_holder` VARCHAR(45) NOT NULL,
  `policy_start_date` DATE NOT NULL,
  `policy_end_date` DATE NOT NULL,
  PRIMARY KEY (`insurance_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`billing`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`billing` (
  `billing_id` INT NOT NULL AUTO_INCREMENT,
  `total_amount` DECIMAL(45,0) NOT NULL,
  `amount_covered_by_insurance` DECIMAL(45,0) NOT NULL,
  `amount_owed_by_patient` DECIMAL(45,0) NOT NULL,
  `claim_submitted_date` DATE NOT NULL,
  `claim_settled_date` DATE NOT NULL,
  `payment_method` VARCHAR(45) NOT NULL,
  `payment_status` VARCHAR(45) NOT NULL,
  `patient_patient_id` INT NOT NULL,
  `insurance_insurance_id` INT NOT NULL,
  PRIMARY KEY (`billing_id`, `insurance_insurance_id`),
  INDEX `fk_billing_patient1_idx` (`patient_patient_id` ASC) VISIBLE,
  INDEX `fk_billing_insurance1_idx` (`insurance_insurance_id` ASC) VISIBLE,
  CONSTRAINT `fk_billing_patient1`
    FOREIGN KEY (`patient_patient_id`)
    REFERENCES `CS4400_project`.`patient` (`patient_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_billing_insurance1`
    FOREIGN KEY (`insurance_insurance_id`)
    REFERENCES `CS4400_project`.`insurance` (`insurance_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`permission`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`permission` (
  `permission_name` VARCHAR(100) NOT NULL,
  `permission_type` VARCHAR(45) NOT NULL,
  `description` VARCHAR(255) NULL DEFAULT NULL,
  PRIMARY KEY (`permission_name`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`soap`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`soap` (
  `soap_id` INT NOT NULL AUTO_INCREMENT,
  `date_created` DATE NOT NULL,
  `subjective` VARCHAR(255) NOT NULL,
  `objective` VARCHAR(255) NOT NULL,
  `assessment` VARCHAR(255) NOT NULL,
  `plan` VARCHAR(255) NOT NULL,
  `patient_patient_id` INT NOT NULL,
  `physician_physician_id` INT NOT NULL,
  `nurse_nurse_id` INT NOT NULL,
  PRIMARY KEY (`soap_id`, `patient_patient_id`, `physician_physician_id`, `nurse_nurse_id`),
  INDEX `fk_soap_patient1_idx` (`patient_patient_id` ASC) VISIBLE,
  INDEX `fk_soap_physician1_idx` (`physician_physician_id` ASC) VISIBLE,
  INDEX `fk_soap_nurse1_idx` (`nurse_nurse_id` ASC) VISIBLE,
  CONSTRAINT `fk_soap_patient1`
    FOREIGN KEY (`patient_patient_id`)
    REFERENCES `CS4400_project`.`patient` (`patient_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_soap_physician1`
    FOREIGN KEY (`physician_physician_id`)
    REFERENCES `CS4400_project`.`physician` (`physician_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_soap_nurse1`
    FOREIGN KEY (`nurse_nurse_id`)
    REFERENCES `CS4400_project`.`nurse` (`nurse_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`physician_has_nurse`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`physician_has_nurse` (
  `physician_physician_id` INT NOT NULL,
  `nurse_nurse_id` INT NOT NULL,
  PRIMARY KEY (`physician_physician_id`, `nurse_nurse_id`),
  INDEX `fk_physician_has_nurse_nurse1_idx` (`nurse_nurse_id` ASC) VISIBLE,
  INDEX `fk_physician_has_nurse_physician1_idx` (`physician_physician_id` ASC) VISIBLE,
  CONSTRAINT `fk_physician_has_nurse_physician1`
    FOREIGN KEY (`physician_physician_id`)
    REFERENCES `CS4400_project`.`physician` (`physician_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_physician_has_nurse_nurse1`
    FOREIGN KEY (`nurse_nurse_id`)
    REFERENCES `CS4400_project`.`nurse` (`nurse_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`patient_has_billing`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`patient_has_billing` (
  `patient_patient_id` INT NOT NULL,
  `billing_billing_id` INT NOT NULL,
  PRIMARY KEY (`patient_patient_id`, `billing_billing_id`),
  INDEX `fk_patient_has_billing_billing1_idx` (`billing_billing_id` ASC) VISIBLE,
  INDEX `fk_patient_has_billing_patient1_idx` (`patient_patient_id` ASC) VISIBLE,
  CONSTRAINT `fk_patient_has_billing_patient1`
    FOREIGN KEY (`patient_patient_id`)
    REFERENCES `CS4400_project`.`patient` (`patient_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_patient_has_billing_billing1`
    FOREIGN KEY (`billing_billing_id`)
    REFERENCES `CS4400_project`.`billing` (`billing_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`roles_has_permission`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`roles_has_permission` (
  `roles_role_name` VARCHAR(50) NOT NULL,
  `permission_permission_name` VARCHAR(100) NOT NULL,
  `permission_type` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`roles_role_name`, `permission_permission_name`),
  INDEX `fk_roles_has_permission1_permission1_idx` (`permission_permission_name` ASC) VISIBLE,
  INDEX `fk_roles_has_permission1_roles1_idx` (`roles_role_name` ASC) VISIBLE,
  CONSTRAINT `fk_roles_has_permission1_roles1`
    FOREIGN KEY (`roles_role_name`)
    REFERENCES `CS4400_project`.`roles` (`role_name`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_roles_has_permission1_permission1`
    FOREIGN KEY (`permission_permission_name`)
    REFERENCES `CS4400_project`.`permission` (`permission_name`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`physician_has_department`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`physician_has_department` (
  `physician_physician_id` INT NOT NULL,
  `department_department_id` INT NOT NULL,
  PRIMARY KEY (`physician_physician_id`, `department_department_id`),
  INDEX `fk_physician_has_department_department1_idx` (`department_department_id` ASC) VISIBLE,
  INDEX `fk_physician_has_department_physician1_idx` (`physician_physician_id` ASC) VISIBLE,
  CONSTRAINT `fk_physician_has_department_physician1`
    FOREIGN KEY (`physician_physician_id`)
    REFERENCES `CS4400_project`.`physician` (`physician_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_physician_has_department_department1`
    FOREIGN KEY (`department_department_id`)
    REFERENCES `CS4400_project`.`department` (`department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`nurse_has_department`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`nurse_has_department` (
  `nurse_nurse_id` INT NOT NULL,
  `department_department_id` INT NOT NULL,
  PRIMARY KEY (`nurse_nurse_id`, `department_department_id`),
  INDEX `fk_nurse_has_department_department1_idx` (`department_department_id` ASC) VISIBLE,
  INDEX `fk_nurse_has_department_nurse1_idx` (`nurse_nurse_id` ASC) VISIBLE,
  CONSTRAINT `fk_nurse_has_department_nurse1`
    FOREIGN KEY (`nurse_nurse_id`)
    REFERENCES `CS4400_project`.`nurse` (`nurse_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_nurse_has_department_department1`
    FOREIGN KEY (`department_department_id`)
    REFERENCES `CS4400_project`.`department` (`department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`patient_has_insurance`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`patient_has_insurance` (
  `patient_patient_id` INT NOT NULL,
  `insurance_insurance_id` INT NOT NULL,
  PRIMARY KEY (`patient_patient_id`, `insurance_insurance_id`),
  INDEX `fk_patient_has_insurance_insurance1_idx` (`insurance_insurance_id` ASC) VISIBLE,
  INDEX `fk_patient_has_insurance_patient1_idx` (`patient_patient_id` ASC) VISIBLE,
  CONSTRAINT `fk_patient_has_insurance_patient1`
    FOREIGN KEY (`patient_patient_id`)
    REFERENCES `CS4400_project`.`patient` (`patient_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_patient_has_insurance_insurance1`
    FOREIGN KEY (`insurance_insurance_id`)
    REFERENCES `CS4400_project`.`insurance` (`insurance_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `CS4400_project`.`covered_services`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`covered_services` (
  `service_id` INT NOT NULL,
  `service_name` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`service_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `CS4400_project`.`insurance_has_covered_services`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CS4400_project`.`insurance_has_covered_services` (
  `insurance_insurance_id` INT NOT NULL,
  `covered_services_service_id` INT NOT NULL,
  PRIMARY KEY (`insurance_insurance_id`, `covered_services_service_id`),
  INDEX `fk_insurance_has_covered_services_covered_services1_idx` (`covered_services_service_id` ASC) VISIBLE,
  INDEX `fk_insurance_has_covered_services_insurance1_idx` (`insurance_insurance_id` ASC) VISIBLE,
  CONSTRAINT `fk_insurance_has_covered_services_insurance1`
    FOREIGN KEY (`insurance_insurance_id`)
    REFERENCES `CS4400_project`.`insurance` (`insurance_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_insurance_has_covered_services_covered_services1`
    FOREIGN KEY (`covered_services_service_id`)
    REFERENCES `CS4400_project`.`covered_services` (`service_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
