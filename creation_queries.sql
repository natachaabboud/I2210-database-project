CREATE DATABASE pharmaceutical_factory;
USE pharmaceutical_factory;


CREATE TABLE medication (
medication_id INT AUTO_INCREMENT,
name VARCHAR(70) UNIQUE NOT NULL,
description VARCHAR(200),
is_locally_manufactured BIT NOT NULL,
unit_price INT,
PRIMARY KEY(medication_id)
);

CREATE TABLE machine_type(
machine_type_id INT AUTO_INCREMENT,
name VARCHAR(30) UNIQUE NOT NULL,
description VARCHAR(200),
PRIMARY KEY(machine_type_id)
);

CREATE TABLE uses_machine_type(
medication_ID INT NOT NULL,
machine_Type_ID INT NOT NULL,
PRIMARY KEY (medication_id, machine_type_id),
FOREIGN KEY(medication_id) REFERENCES medication(medication_id),
FOREIGN KEY(machine_type_id) REFERENCES machine_type(machine_type_id)
);

CREATE TABLE lab(
lab_id INT AUTO_INCREMENT,
name VARCHAR(40) UNIQUE NOT NULL, 
address VARCHAR(150),
phone_number VARCHAR(25) UNIQUE NOT NULL,
PRIMARY KEY(lab_id)
);

CREATE TABLE researches(
lab_id INT NOT NULL,
medication_id INT NOT NULL,
start_date DATE NOT NULL,
end_date DATE,
PRIMARY KEY(lab_id, medication_id),
FOREIGN KEY(lab_id) REFERENCES lab(lab_id),
FOREIGN KEY(medication_id) REFERENCES medication(medication_id)
);

CREATE TABLE medical_condition(
condition_id INT AUTO_INCREMENT,
name VARCHAR(70) UNIQUE,
PRIMARY KEY(condition_id)
);

CREATE TABLE treats(
condition_id INT NOT NULL,
medication_id INT NOT NULL,
dosage_indications VARCHAR(200),
PRIMARY KEY(condition_id, medication_id),
FOREIGN KEY(condition_id) REFERENCES medical_condition(condition_id),
FOREIGN KEY(medication_id) REFERENCES medication(medication_id)
);

CREATE TABLE interacts_with(
medication1_id INT NOT NULL,
medication2_id INT NOT NULL,
interaction_description VARCHAR(200),
PRIMARY KEY(medication1_id, medication2_id),
FOREIGN KEY(medication1_id) REFERENCES medication(medication_id),
FOREIGN KEY(medication2_id) REFERENCES medication(medication_id)
);

CREATE TABLE manufacturer(
manufacturer_id INT AUTO_INCREMENT,
name VARCHAR(70) NOT NULL,
address VARCHAR(150),
phone_number VARCHAR(25) UNIQUE,
PRIMARY KEY(manufacturer_id)
);

CREATE TABLE machine(
machine_id INT AUTO_INCREMENT,
is_functional BIT NOT NULL,
factory_block VARCHAR(70),
manufacturer_id INT NOT NULL,
machine_type_id INT NOT NULL,
PRIMARY KEY(machine_id),
FOREIGN KEY(manufacturer_id) REFERENCES manufacturer(manufacturer_id),
FOREIGN KEY(machine_type_id) REFERENCES machine_type(machine_type_id)
);

CREATE TABLE batch_status(
batch_status_id INT AUTO_INCREMENT,
name VARCHAR(70) UNIQUE NOT NULL,
PRIMARY KEY(batch_status_id)
);

CREATE TABLE batch(
batch_id INT AUTO_INCREMENT,
quantity_produced INT NOT NULL,
quantity_in_stock INT NOT NULL,
expiry_date DATE,
start_date DATE,
end_date DATE,
barcode VARCHAR(50),
medication_id INT NOT NULL,
batch_status_id INT NOT NULL,
PRIMARY KEY(batch_id),
FOREIGN KEY(medication_id) REFERENCES medication(medication_id),
FOREIGN KEY(batch_status_id) REFERENCES batch_status(batch_status_id)
);

CREATE TABLE uses_machine(
machine_id INT NOT NULL,
batch_id INT NOT NULL,
PRIMARY KEY(machine_id, batch_id),
FOREIGN KEY(machine_id) REFERENCES machine(machine_id),
FOREIGN KEY(batch_id) REFERENCES batch(batch_id)
);

CREATE TABLE department(
department_id INT AUTO_INCREMENT,
name VARCHAR(70) UNIQUE NOT NULL,
description VARCHAR(200),
PRIMARY KEY(department_id)
);

CREATE TABLE job_position(
position_id INT AUTO_INCREMENT,
name VARCHAR(30) UNIQUE NOT NULL,
starting_salary SMALLINT NOT NULL,
PRIMARY KEY(position_id)
);

CREATE TABLE employee(
employee_id INT AUTO_INCREMENT,
first_name VARCHAR(30) NOT NULL,
last_name VARCHAR(30) NOT NULL,
phone_number VARCHAR(25) UNIQUE NOT NULL,
date_of_birth DATE,
address VARCHAR(150),
salary SMALLINT NOT NULL,
department_id INT NOT NULL,
position_id INT NOT NULL,
PRIMARY KEY(employee_id),
FOREIGN KEY(department_id) references department(department_id),
FOREIGN KEY(position_id) references job_position(position_id)
);

CREATE TABLE material(
material_id INT AUTO_INCREMENT,
name VARCHAR(50) UNIQUE NOT NULL,
PRIMARY KEY(material_id)
);

CREATE TABLE uses_material(
batch_id INT NOT NULL,
material_id INT NOT NULL,
PRIMARY KEY(batch_id, material_id),
FOREIGN KEY(batch_id) REFERENCES batch(batch_id),
FOREIGN KEY(material_id) REFERENCES material(material_id)
);

CREATE TABLE supplier(
supplier_id INT AUTO_INCREMENT,
name VARCHAR(70) NOT NULL,
address VARCHAR(150),
phone_number VARCHAR(25) UNIQUE,
PRIMARY KEY(supplier_id)
);

CREATE TABLE supplies_material(
supplier_id INT NOT NULL,
material_id INT NOT NULL,
PRIMARY KEY(supplier_id, material_id),
FOREIGN KEY(supplier_id) REFERENCES supplier(supplier_id),
FOREIGN KEY(material_id) REFERENCES material(material_id)
);

CREATE TABLE ingredient(
ingredient_id INT AUTO_INCREMENT,
name VARCHAR(70) UNIQUE NOT NULL,
PRIMARY KEY(ingredient_id)
);

CREATE TABLE supplies_ingredient(
supplier_id INT NOT NULL,
ingredient_id INT NOT NULL,
PRIMARY KEY(supplier_id, ingredient_id),
FOREIGN KEY(supplier_id) REFERENCES supplier(supplier_id),
FOREIGN KEY(ingredient_id) REFERENCES ingredient(ingredient_id)
);

CREATE TABLE allergy(
allergy_id INT AUTO_INCREMENT,
name VARCHAR(70) UNIQUE NOT NULL,
PRIMARY KEY(allergy_id)
);

CREATE TABLE allergy_association(
ingredient_id INT NOT NULL,
allergy_id INT NOT NULL,
PRIMARY KEY(ingredient_id, allergy_id),
FOREIGN KEY(ingredient_id) REFERENCES ingredient(ingredient_id),
FOREIGN KEY(allergy_id) REFERENCES allergy(allergy_id)
);

CREATE TABLE medication_made_of(
medication_id INT NOT NULL,
ingredient_id INT NOT NULL,
is_active BIT NOT NULL,
percentage TINYINT,
PRIMARY KEY(medication_id, ingredient_id),
FOREIGN KEY(medication_id) REFERENCES medication(medication_id),
FOREIGN KEY(ingredient_id) REFERENCES ingredient(ingredient_id)
);

CREATE TABLE institution_type(
institution_type_id INT AUTO_INCREMENT,
name VARCHAR(50) UNIQUE NOT NULL,
PRIMARY KEY(institution_type_id)
);

CREATE TABLE institution(
institution_id INT AUTO_INCREMENT,
name VARCHAR(70) NOT NULL,
address VARCHAR(150),
country_code VARCHAR(3),
institution_type_id INT NOT NULL,
PRIMARY KEY(institution_id),
FOREIGN KEY(institution_type_id) REFERENCES institution_type(institution_type_id)
);

CREATE TABLE representative(
representative_id INT AUTO_INCREMENT,
first_name VARCHAR(30) NOT NULL,
last_name VARCHAR(30) NOT NULL,
phone_number VARCHAR(25) UNIQUE NOT NULL,
address VARCHAR(150),
institution_id INT NOT NULL,
PRIMARY KEY(representative_id),
FOREIGN KEY(institution_id) REFERENCES institution(institution_id)
);

CREATE TABLE order_status(
order_status_id INT AUTO_INCREMENT,
name VARCHAR(30) UNIQUE NOT NULL,
PRIMARY KEY(order_status_id)
);

CREATE TABLE client_order(
order_id INT AUTO_INCREMENT,
order_date DATE NOT NULL,
discount SMALLINT NOT NULL,
order_status_id INT NOT NULL,
representative_id INT NOT NULL,
PRIMARY KEY(order_id),
FOREIGN KEY(order_status_id) REFERENCES order_status(order_status_id),
FOREIGN KEY(representative_id) REFERENCES representative(representative_id)
);

CREATE TABLE medication_in_order(
medication_id INT NOT NULL,
order_id INT NOT NULL,
quantity INT NOT NULL,
PRIMARY KEY(medication_id, order_id),
FOREIGN KEY(medication_id) REFERENCES medication(medication_id),
FOREIGN KEY(order_id) REFERENCES client_order(order_id)
);

CREATE TABLE works_on(
employee_id INT NOT NULL,
batch_id INT NOT NULL,
PRIMARY KEY(employee_id, batch_id),
FOREIGN KEY(employee_id) REFERENCES employee(employee_id),
FOREIGN KEY(batch_id) REFERENCES batch(batch_id)
);