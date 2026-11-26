USE pharmaceutical_factory;

INSERT INTO batch_status(name)
VALUES 
('planned'),
('in production'),
('under quality control'),
('approved'),
('rejected'),
('quarantined'),
('packaged'),
('completed'),
('reserved'),
('dispatched');

INSERT INTO order_status(name)
VALUES
('pending'),
('confirmed'),
('in preparation'),
('ready for delivery'),
('delivered'),
('cancelled'),
('returned'),
('rejected');

INSERT INTO medication (name, description, is_locally_manufactured, unit_price) VALUES
('Panda-OL 500mg', 'Paracetamol-based analgesic with fast absorption for pain and fever relief', 1, 6),
('Panadol Advance 500mg', 'Paracetamol-based analgesic with fast absorption for pain and fever relief', 0, NULL),
('Solba-D-In Tablets', 'Combination analgesic containing paracetamol, codeine, and caffeine for moderate pain relief', 1, 8),
('Warfarin', 'Anticoagulant used to prevent blood clots', 0, NULL),
('Diazepamita', 'Sedative medication', 1, 12),
('Omnipakk', 'Iodinated contrast agent used in imaging procedures', 1, 23),
('Clear-Breath', 'Cough and cold syrup', 0, NULL),
('Paraceta Syrup', 'Paracetamol syrup for pain and fever relief', 1, 7);


INSERT INTO interacts_with(medication1_id, medication2_id, interaction_description) VALUES
(1, 4, 'Increased anticoagulant effect and bleeding risk due to paracetamol component'),
(2, 4, 'Increased anticoagulant effect and bleeding risk due to paracetamol component'),
(3, 4, 'Increased anticoagulant effect and bleeding risk due to paracetamol component'),
(3, 5, 'Increased sedation and respiratory depression risk due to codeine component');

INSERT INTO allergy (name) VALUES 
('Tartrazine sensitivity'),
('Yellow dye allergy'),
('Azo dye sensitivity'),
('Iodine Sensitivity');

INSERT INTO ingredient(name) VALUES
('Paracetamol'),
('Maize Starch'),
('Povidone'),
('Potassium Sorbate'),
('Talc'),
('Stearic Acid'),
('Codeine Phosphate'),
('Caffeine'),
('Pregelatinized Starch'),
('Magnesium Stearate'),
('Diazepam'),
('Lactose Monohydrate'),
('Microcrystalline Cellulose'),
('Iohexol'),
('Trometamol'),
('Calcium Disodium Edetate'),
('Hydrochloric Acid'),
('Sodium Hydroxide'),
('Sucrose'),
('Sorbitol'),
('Glycerol'),
('Tartrazine'),
('Purified Water');

INSERT INTO allergy_association(ingredient_id, allergy_id) VALUES
(22, 1),
(22, 2),
(22, 3),
(14, 4);


INSERT INTO medication_made_of(medication_id, ingredient_id, percentage, is_active) VALUES
(1, 1, 95, 1),
(1, 2, NULL, 0),
(1, 3, NULL, 0),
(1, 5, NULL, 0),
(1, 6, NULL, 0),
(3, 1, 80, 1),
(3, 7, 5, 1),
(3, 8, 5, 1),
(3, 9, NULL, 0),
(3, 10, NULL, 0),
(5, 11, 2, 1),
(5, 12, NULL, 0),
(5, 13, NULL, 0),
(6, 14, 85, 1),
(6, 15, NULL, 0),
(6, 16, NULL, 0),
(6, 17, NULL, 0),
(6, 18, NULL, 0),
(8, 1, 3, 1),
(8, 19, NULL, 0),
(8, 20, NULL, 0),
(8, 21, NULL, 0),
(8, 22, NULL, 0),
(8, 23, NULL, 0);


INSERT INTO machine_type (name, description) VALUES
('Bottler', 'Automatic machine for filling liquid bottles'),
('Mixer', 'High-speed blender for powders'),
('Tablet Press', 'Compresses powder into tablets'),
('Coating Machine', 'Applies film coating to tablets'),
('Blister Packaging Machine', 'Packages tablets into blister packs'),
('Granulator', 'Forms granules from powder for tablet production'),
('Sterile Filling Machine', 'Fills sterile injectable solutions into vials'),
('Autoclave', 'Sterilizes equipment and solutions using high-pressure steam'),
('Liquid Filling Machine', 'Fills liquid medications into bottles with high precision');

INSERT INTO uses_machine_type (medication_id, machine_type_id) VALUES
(1, 2),
(1, 6),
(1, 3),
(1, 4),
(1, 5),
(3, 2),
(3, 6),
(3, 3),
(3, 4),
(3, 5),
(5, 2),
(5, 6),
(5, 3),
(5, 4),
(5, 5),
(6, 2),
(6, 7),
(6, 8), 
(8, 2),
(8, 9), 
(8, 1); 


INSERT INTO medical_condition (Name) VALUES
('Pain'),
('Fever'),
('Moderate Pain'),
('Anxiety'),
('Seizures'),
('Insomnia'),
('Thromboembolism'),
('Blood Clots'),
('Diagnostic Imaging Requirement'),
('Asthma'),
('Diabetes Mellitus');

INSERT INTO institution_type(name) VALUES
('Hospital'),
('Pharmacy'),
('Clinic'),
('Ministry'),
('Distributor'),
('NGO'),
('Insurance Company'),
('University'),
('Private Company');


INSERT INTO institution (name, address, country_code, institution_type_id) VALUES
('Hôtel-Dieu de France',  'Beirut, Achrafieh, Boulevard Alfred Naccache', 961, 1),
('AUBMC', 'Beirut, Hamra, Cairo Street', 961, 1),
('Caritas', 'Sin El Fil, Dr. Hajjar Street', 961, 6),
('Hôpital Pitié-Salpêtrière', 'Paris, 47-83 Boulevard de l’Hôpital', 33, 1),
('OCP Répartition', '2 Rue Galien, 93400 Saint-Ouen-sur-Seine', 33, 5),
('Ministry of Public Health Afghanistan', 'Kabul, Sehat-e-Ama Square, Wazir Akbar Khan Road', 93, 4),
('University of Zimbabwe', 'Harare, Mount Pleasant', 263, 8);

INSERT INTO representative (first_name, last_name, phone_number, address, institution_id) VALUES
('Mira', 'Haddad', '+961 70145678', 'Beirut, Achrafieh', 1),
('Georges', 'Khoury', '+961 71156789', 'Beirut, Hamra', 3),
('Lina', 'Mansour', '+961 76167890', 'Beirut, Verdun', 4),
('Fadi', 'Saliba', '+961 3178901', 'Jounieh, Sarba', 5);


INSERT INTO department (name, description) VALUES 
('Science and Research', 'Tests every product for safety and purity'),
('Sales', 'Handles customer relations and orders'),
('IT Support', 'Manages systems and technical issues'),
('Production', 'Manufactures medications according to approved formulas'),
('Quality Control', 'Tests raw materials and finished products'),
('Warehouse', 'Stores raw materials and finished products'),
('Maintenance', 'Maintains machines and production equipment');


INSERT INTO job_position (name, starting_salary) VALUES 
('Research Assistant', 500),
('Sales Representative', 700),
('IT Support Officer', 550),
('Production Worker', 400),
('Quality Control Officer', 600),
('Warehouse Clerk', 400),
('Maintenance Technician', 500),
('Department Manager', 1200);

INSERT INTO employee (first_name, last_name, phone_number, date_of_birth, address, salary, department_id, position_id) VALUES 
('Alice', 'Khoury', '+961 70400590', '1994-05-05', 'Achrafieh, Beirut', 600, 1, 1), 
('David', 'Matar', '+961 71200300', '2002-11-03', 'Jounieh, Keserwan', 700, 2, 2),
('Sarah', 'Masry', '+961 71003002', '1980-03-27', 'Saida, South Lebanon', 400, 7, 7),
('Nadine', 'Khoury', '+961 70123456', '1988-04-12', 'Zahle, Bekaa', 1200, 1, 8),
('Nathalie', 'Abdo', '+961 70428590', '2001-11-11', 'Tripoli, North Lebanon', 1200, 2, 8),
('Nourane', 'Aoun', '+961 3769234', '1990-01-28', 'Baabda, Mount Lebanon', 1200, 3, 8),
('Rami', 'Haddad', '+961 71124567', '1985-09-25', 'Byblos, Mount Lebanon', 1400, 4, 8),
('Karim', 'Mansour', '+961 3125678', '1983-02-21', 'Nabatieh, South Lebanon', 1200, 5, 8),
('Amina', 'Khairallah', '+961 3923672', '1987-04-02', 'Aley, Mount Lebanon', 1200, 6, 8),
('Elie', 'Nassar', '+961 76126789', '1986-06-30', 'Bcharre, North Lebanon', 1400, 7, 8),
('Maya', 'Saad', '+961 70127890', '1995-03-14', 'Verdun, Beirut', 700, 1, 1),
('Hussein', 'Karam', '+961 71128901', '1993-11-02', 'Tyre, South Lebanon', 700, 2, 2),
('Tala', 'Abi Daher', '+961 3129012', '1996-07-21', 'Broummana, Mount Lebanon', 550, 3, 3),
('Ali', 'Fakhoury', '+961 76130123', '1994-12-09', 'Hermel, Bekaa', 400, 4, 4),
('Rana', 'Mouawad', '+961 70131234', '1992-05-27', 'Batroun, North Lebanon', 600, 5, 5),
('Joseph', 'Aoun', '+961 71132345', '1997-08-16', 'Jbeil, Mount Lebanon', 400, 6, 6),
('Samer', 'Saliba', '+961 3133456', '1991-10-04', 'Jezzine, South Lebanon', 500, 7, 7),
('Nour', 'Khoury', '+961 70133456', '1990-01-18', 'Hamra, Beirut', 700, 1, 1),
('Rami', 'Haddad', '+961 71134567', '1989-06-23', 'Antelias, Mount Lebanon', 700, 1, 1),
('Zeina', 'Makhlouf', '+961 76135678', '1998-02-11', 'Minieh, North Lebanon', 700, 2, 2),
('Karim', 'Nassar', '+961 3136789', '1994-09-30', 'Chtaura, Bekaa', 500, 2, 2),
('Lynn', 'Habib', '+961 70136789', '1996-04-05', 'Hazmieh, Mount Lebanon', 550, 3, 3),
('Omar', 'Choueiri', '+961 71137890', '1992-12-17', 'Dhour El Choueir, Mount Lebanon', 550, 3, 3),
('Dalia', 'Harb', '+961 76138901', '1999-07-08', 'Marjayoun, South Lebanon', 400, 4, 4),
('Fadi', 'Azzi', '+961 3138901', '1993-03-26', 'Koura, North Lebanon', 600, 4, 4),
('Yara', 'Nehme', '+961 70139012', '1995-10-12', 'Sin El Fil, Mount Lebanon', 600, 5, 5),
('Jad', 'Tannous', '+961 71140123', '1991-08-29', 'Chouf, Mount Lebanon', 400, 5, 6),
('Hiba', 'Gerges', '+961 76141234', '1988-11-15', 'Rashaya, Bekaa', 400, 6, 6),
('Marwan', 'Sfeir', '+961 3141234', '1997-01-07', 'Zgharta, North Lebanon', 500, 6, 6),
('Carine', 'Bou Saab', '+961 70142345', '1990-05-19', 'Beit Mery, Mount Lebanon', 500, 7, 7),
('Nader', 'Gemayel', '+961 71143456', '1998-09-03', 'Keserwan, Mount Lebanon', 600, 7, 7),
('Mira', 'El Helou', '+961 76144567', '1994-04-22', 'Raouche, Beirut', 700, 1, 1),
('Charbel', 'Daher', '+961 3144567', '1992-02-14', 'Baalbek, Bekaa', 800, 4, 4);


INSERT INTO batch(quantity_produced, quantity_in_stock, expiry_date, start_date, end_date, barcode, medication_id, batch_status_id) VALUES
(300, 0, '2026-06-09', '2023-12-03', '2024-06-10', '5280000000395', 6, 8),
(700, 50, '2027-05-10', '2025-04-01', '2025-04-20', '5280000000293', 1, 8),
(1500, 700, '2027-06-15', '2025-04-20', '2025-05-03', '5280000000929', 3, 8),
(0, 0, NULL, '2026-04-28', NULL, NULL, 1, 1),
(2000, 2000, '2027-08-01', '2026-05-02', NULL, NULL, 5, 2);


INSERT INTO client_order(order_date, discount, order_status_id, representative_id) VALUES
('2025-01-12', 0, 5, 1),
('2025-06-25', 0, 5, 2),
('2025-12-10', 0, 5, 1),
('2026-04-02', 15, 3, 3),
('2026-05-05', 0, 1, 4);

INSERT INTO lab(name, address, phone_number) VALUES
('MedLabs Lebanon', 'Beirut, Verdun, Concorde Center', '+961 1799000'),
('Kamal A. Shair Central Laboratory', 'Beirut, Hamra, American University of Beirut Medical Center', '+961 1350000'),
('LabMedica', 'Jounieh, Kaslik, near USEK', '+961 9712345');


INSERT INTO manufacturer (name, address, phone_number) VALUES
('Takeda Pharmaceutical Company', 'Osaka, Japan', '+81 662041111'),
('Astellas Pharma Inc.', 'Tokyo, Japan', '+81 332443000'),
('Bayer AG', 'Leverkusen, Germany', '+49 2143010');

INSERT INTO machine(is_functional, factory_block, manufacturer_id, machine_type_id) VALUES
(1, '1A', 1, 1),
(0, '1A', 1, 2),
(1, '1A', 3, 4),
(1, '1A', 2, 7),
(1, '1A', 3, 8),
(0, '1A', 1, 2),
(1, '1A', 1, 2),
(0, '1A', 3, 3),
(1, '1A', 2, 4),
(1, '1A', 3, 3),
(1, '1A', 1, 2),
(0, '1A', 1, 1),
(1, '2C', 1, 1),
(1, '2C', 1, 2),
(1, '2C', 3, 3),
(1, '2C', 2, 4),
(1, '2C', 3, 5),
(1, '2C', 1, 6),
(1, '2C', 1, 7),
(1, '2C', 1, 8),
(1, '2C', 1, 9),
(1, '3A', 1, 5),
(0, '1B', 1, 2),
(1, '5D', 1, 1),
(1, '3A', 3, 2),
(1, '3A', 1, 3),
(1, '3A', 2, 4),
(1, '3B', 2, 6);



INSERT INTO material(name) VALUES
('Plastic Bottle'),
('Blister Pack'),
('Cardboard Box'),
('Label'),
('Bottle Cap'),
('Aluminum Foil'),
('Glass Vial'),
('Rubber Stopper'),
('Syringe'),
('Leaflet');

INSERT INTO uses_material(batch_id, material_id) VALUES
(1, 7), (1,8), (1,9), (1,4), (1,3), (1,10),
(2, 2), (2,6), (2, 3), (2,4), (2,10),
(3, 2), (3, 6), (3, 3), (3,4), (3,10),
(4, 2), (4,6), (4, 3), (4,4), (4,10),
(5, 2), (5,6), (5, 3), (5,4), (5,10);

INSERT INTO medication_in_order(medication_id, order_id, quantity) VALUES
(1, 1, 200), (3, 1, 150),
(1, 2, 300), (3, 2, 400), (6, 2, 300),
(3, 3, 250), (1, 3, 150),
(3, 4, 300), (1, 4, 100),
(1, 5, 500), (5, 5, 200);

INSERT INTO researches(medication_id, lab_id, start_date, end_date) VALUES
(1, 3, '2023-01-05', '2023-06-15'),
(3, 3, '2023-02-10', '2023-09-08'),
(5, 3, '2023-03-14', '2023-08-28'),
(6, 2, '2023-06-01', '2024-01-12'),
(8, 1, '2024-05-28', NULL);

INSERT INTO supplier(name, address, phone_number) VALUES
('Johny', 'Lebanon', '+961 3000000'),
('CedarMed Supplies', 'Beirut, Lebanon', '+961 1111222'),
('EuroPharma Distribution', 'Lyon, France', '+33 472123456'),
('Nippon Medical Trading', 'Osaka, Japan', '+81 661234567'),
('MedGlobal Supplies', 'Dubai, United Arab Emirates', '+971 42123456'),
('Anatolia Pharma Trade', 'Istanbul, Turkey', '+90 2121234567');

INSERT INTO supplies_ingredient(supplier_id, ingredient_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 5), (1, 6), (1,19), (1, 20), (1,21), (1,22), (1,23),
(2, 1), (2, 5), (2, 7), (2, 8), (2, 9), (2,10), (2, 11), (2,12), (2,14), (2,15),
(3, 1), (3, 4), (3, 6), (3, 9), (3, 13), (3,14), (3, 17);

INSERT INTO supplies_material(supplier_id, material_id) VALUES
(2,3), (2,4), (2,5), (2,7),
(4,1), (4,2), (4,3), (4,7), (4,10),
(5,2), (5,3), (5,4), (5,8), (5,9), (5,10),
(6,1), (6,2), (6,5), (6,6), (6,7), (6,10);

INSERT INTO treats(condition_id, medication_id, dosage_indications) VALUES
(1, 1, '1 tablet if weight is less than 50kg, or up to 2 tablets otherwise, preferably after food.'),
(2, 1, '1 tablet if weight is less than 50kg, or up to 2 tablets otherwise, preferably after food.'),
(3, 3, '1 tablet when needed for stronger pain, only if basic pain relief is not enough'),
(4,5, '1 tablet when prescribed for anxiety symptoms.'),
(5,5, 'Take according to a stricter doctor-prescribed schedule for seizure control.'),
(6,5, 'Take before bedtime only when prescribed.'),
(9,6, 'Administered by medical staff before or during the imaging procedure, depending on the type of scan.'),
(1,8, '15 mL'),
(2,8, '15 mL');

INSERT INTO uses_machine(machine_id, batch_id) VALUES
(4,1), (5,1), (6,1),
(7,2), (8,2), (9,2), (22,2), (18,2),
(6,3), (10,3), (3,3), (17,3), (18,3),
(14,4), (15,4), (16,4), (17,4), (18,4),
(25,5), (26,5), (27,5), (22,5), (28,5);

INSERT INTO works_on(employee_id, batch_id) VALUES
(4,1), (2,1), (13,1), (14,1), (15,1), (9,1), (17,1),
(11,2), (5,2), (6,2), (7,2), (8,2), (9,2), (17,2),
(18,3), (12,3), (23,3), (24,3), (15,3), (16,3), (3,3),
(19,4), (7,4), (25,4),
(19,5), (7,5), (14,5), (24,5), (25,5);

