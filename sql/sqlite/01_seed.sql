-- Simulated course seed data. Sales/Inventory receive the fixed technical snapshot 2025-03-24 12:00:00.

INSERT INTO Company (name, tax_id) VALUES ('KJ CORP SAC', '20606495502');

INSERT INTO Suppliers (company_id, name, address, phone, email, country) VALUES (1, 'Solar Supplier S.A.', 'Av. Energy 123, Lima', '987654321', 'contact@solarsa.com', 'Peru'), (1, 'Global Security', 'Calle Locks 456, Lima', '923456789', 'sales@globalsecurity.com', 'Peru'), (1, 'SolarTech Inc.', '123 Solar Ave, Lima', '987654321', 'info@solartech.com', 'Peru'), (1, 'EcoPower Solutions', '456 Green St, Arequipa', '912345678', 'sales@ecopower.com', 'Peru'), (1, 'SecureLock Co.', '789 Security Blvd, Trujillo', '923456789', 'support@securelock.com', 'Peru'), (1, 'Hardware World', '321 Tool Rd, Chiclayo', '934567890', 'contact@hardwareworld.com', 'Peru'), (1, 'Bath Essentials', '654 Bath St, Piura', '945678901', 'info@bathessentials.com', 'Peru'), (1, 'Energy Plus', '987 Power Ave, Cusco', '956789012', 'sales@energyplus.com', 'Peru'), (1, 'Global Electronics', '111 Tech Rd, Iquitos', '967890123', 'support@globalelectronics.com', 'Peru'), (1, 'Home Improvement Inc.', '222 Home St, Huancayo', '978901234', 'info@homeimprovement.com', 'Peru');

INSERT INTO Categories (name) VALUES ('Solar Energy'), ('Security'), ('Hardware'), ('Bathroom');

INSERT INTO Products (company_id, category_id, name, brand, model, weight, height, width, depth, voltage, amperage, watts, color, material, cable_thickness, terminals, price, ean, supplier_id) VALUES (1, 1, 'Solar Panel 100W', 'Apollo', 'AP100W', 12.5, 120.0, 54.0, 3.5, 18.0, 5.5, 100, 'Black', 'Silicon', NULL, NULL, 150.00, '1234567890123', 1), (1, 2, 'Digital Lock', 'FortLock', 'FL-D123', 2.0, 15.0, 7.5, 3.0, NULL, NULL, NULL, 'Silver', 'Stainless Steel', NULL, NULL, 250.00, '9876543210987', 2), (1, 1, 'Solar Panel 200W', 'Apollo', 'AP200W', 15.0, 150.0, 60.0, 4.0, 24.0, 8.3, 200, 'Black', 'Silicon', NULL, NULL, 250.00, '1234567890124', 1), (1, 1, 'Solar Inverter 5000W', 'SunPower', 'SP5000', 10.0, 30.0, 20.0, 15.0, 220.0, 22.7, 5000, 'Gray', 'Aluminum', NULL, NULL, 1200.00, '1234567890125', 1), (1, 2, 'Smart Lock Pro', 'FortLock', 'FL-S123', 1.5, 10.0, 5.0, 2.5, NULL, NULL, NULL, 'Silver', 'Stainless Steel', NULL, NULL, 300.00, '1234567890126', 3), (1, 2, 'Security Camera 4K', 'SecureCam', 'SC4K', 2.5, 20.0, 15.0, 10.0, NULL, NULL, NULL, 'Black', 'Plastic', NULL, NULL, 150.00, '1234567890127', 3), (1, 3, 'Drill Machine 800W', 'ToolMaster', 'TM800', 3.0, 25.0, 10.0, 8.0, NULL, NULL, NULL, 'Blue', 'Metal', NULL, NULL, 80.00, '1234567890128', 4), (1, 3, 'Hammer Drill 1000W', 'ToolMaster', 'TM1000', 4.0, 30.0, 12.0, 10.0, NULL, NULL, NULL, 'Red', 'Metal', NULL, NULL, 120.00, '1234567890129', 4), (1, 4, 'Shower Set Chrome', 'BathElegance', 'BE-SC', 2.0, 15.0, 10.0, 5.0, NULL, NULL, NULL, 'Chrome', 'Brass', NULL, NULL, 50.00, '1234567890130', 5), (1, 4, 'Faucet Modern', 'BathElegance', 'BE-FM', 1.5, 12.0, 8.0, 4.0, NULL, NULL, NULL, 'Silver', 'Stainless Steel', NULL, NULL, 70.00, '1234567890131', 5), (1, 1, 'Solar Battery 100Ah', 'EcoPower', 'EP100', 25.0, 20.0, 15.0, 10.0, 12.0, 8.3, NULL, 'White', 'Plastic', NULL, NULL, 300.00, '1234567890132', 2), (1, 1, 'Solar Panel 300W', 'Apollo', 'AP300W', 18.0, 180.0, 70.0, 5.0, 36.0, 8.3, 300, 'Black', 'Silicon', NULL, NULL, 350.00, '1234567890133', 1), (1, 2, 'Biometric Lock', 'FortLock', 'FL-B123', 2.0, 12.0, 6.0, 3.0, NULL, NULL, NULL, 'Black', 'Metal', NULL, NULL, 400.00, '1234567890134', 3), (1, 2, 'Wireless Alarm System', 'SecureCam', 'SC-WA', 3.0, 25.0, 20.0, 15.0, NULL, NULL, NULL, 'White', 'Plastic', NULL, NULL, 200.00, '1234567890135', 3), (1, 3, 'Circular Saw 1500W', 'ToolMaster', 'TM1500', 5.0, 35.0, 15.0, 12.0, NULL, NULL, NULL, 'Green', 'Metal', NULL, NULL, 150.00, '1234567890136', 4), (1, 3, 'Angle Grinder 1200W', 'ToolMaster', 'TM1200', 4.5, 30.0, 12.0, 10.0, NULL, NULL, NULL, 'Yellow', 'Metal', NULL, NULL, 130.00, '1234567890137', 4), (1, 4, 'Bathtub Faucet', 'BathElegance', 'BE-BF', 2.5, 18.0, 10.0, 6.0, NULL, NULL, NULL, 'Gold', 'Brass', NULL, NULL, 90.00, '1234567890138', 5), (1, 4, 'Shower Head Rain', 'BathElegance', 'BE-SR', 1.0, 10.0, 8.0, 4.0, NULL, NULL, NULL, 'Chrome', 'Stainless Steel', NULL, NULL, 60.00, '1234567890139', 5), (1, 1, 'Solar Charge Controller', 'EcoPower', 'EP-SCC', 1.0, 10.0, 8.0, 4.0, 12.0, 10.0, NULL, 'Black', 'Plastic', NULL, NULL, 100.00, '1234567890140', 2), (1, 1, 'Solar Panel 400W', 'Apollo', 'AP400W', 20.0, 200.0, 80.0, 6.0, 48.0, 8.3, 400, 'Black', 'Silicon', NULL, NULL, 450.00, '1234567890141', 1), (1, 2, 'Keyless Entry Lock', 'FortLock', 'FL-K123', 1.8, 11.0, 5.5, 3.0, NULL, NULL, NULL, 'Silver', 'Metal', NULL, NULL, 350.00, '1234567890142', 3), (1, 2, 'Surveillance Camera', 'SecureCam', 'SC-SC', 2.0, 18.0, 12.0, 8.0, NULL, NULL, NULL, 'Black', 'Plastic', NULL, NULL, 180.00, '1234567890143', 3), (1, 3, 'Jigsaw 800W', 'ToolMaster', 'TM800J', 3.5, 28.0, 10.0, 8.0, NULL, NULL, NULL, 'Blue', 'Metal', NULL, NULL, 90.00, '1234567890144', 4), (1, 3, 'Impact Wrench', 'ToolMaster', 'TM-IW', 4.0, 30.0, 12.0, 10.0, NULL, NULL, NULL, 'Red', 'Metal', NULL, NULL, 140.00, '1234567890145', 4), (1, 4, 'Towel Rack Chrome', 'BathElegance', 'BE-TR', 1.5, 15.0, 5.0, 3.0, NULL, NULL, NULL, 'Chrome', 'Stainless Steel', NULL, NULL, 40.00, '1234567890146', 5);

INSERT INTO Inventory (product_id, stock, update_date) VALUES (1, 100, '2025-03-24 12:00:00'), (2, 50, '2025-03-24 12:00:00'), (3, 50, '2025-03-24 12:00:00'), (4, 30, '2025-03-24 12:00:00'), (5, 100, '2025-03-24 12:00:00'), (6, 80, '2025-03-24 12:00:00'), (7, 120, '2025-03-24 12:00:00'), (8, 90, '2025-03-24 12:00:00'), (9, 60, '2025-03-24 12:00:00'), (10, 70, '2025-03-24 12:00:00'), (11, 40, '2025-03-24 12:00:00'), (12, 50, '2025-03-24 12:00:00'), (13, 30, '2025-03-24 12:00:00'), (14, 60, '2025-03-24 12:00:00'), (15, 80, '2025-03-24 12:00:00'), (16, 70, '2025-03-24 12:00:00'), (17, 50, '2025-03-24 12:00:00'), (18, 60, '2025-03-24 12:00:00'), (19, 40, '2025-03-24 12:00:00'), (20, 30, '2025-03-24 12:00:00'), (21, 50, '2025-03-24 12:00:00'), (22, 60, '2025-03-24 12:00:00'), (23, 70, '2025-03-24 12:00:00'), (24, 80, '2025-03-24 12:00:00'), (25, 50, '2025-03-24 12:00:00');

INSERT INTO Customers (company_id, document_type, document_number, name, address, district, province, country, contact_name, contact_email, contact_phone) VALUES (1, 'DNI', '10345678', 'Maria Gonzalez', 'Calle Primavera 123, Lima', 'Miraflores', 'Lima', 'Peru', 'Maria Gonzalez', 'maria@example.com', '987654321'), (1, 'RUC', '21567890124', 'Tienda ABC', 'Av. Libertad 456, Arequipa', 'Yanahuara', 'Arequipa', 'Peru', 'Carlos Ruiz', 'carlos@abc.com', '912345678'), (1, 'DNI', '87654321', 'Juan Perez', 'Calle Sol 789, Trujillo', 'Trujillo', 'La Libertad', 'Peru', 'Juan Perez', 'juan@example.com', '923456789'), (1, 'RUC', '20567890125', 'Ferreteria XYZ', 'Av. Industrial 321, Chiclayo', 'Chiclayo', 'Lambayeque', 'Peru', 'Ana Lopez', 'ana@xyz.com', '934567890'), (1, 'DNI', '23456781', 'Pedro Sanchez', 'Calle Luna 654, Piura', 'Piura', 'Piura', 'Peru', 'Pedro Sanchez', 'pedro@example.com', '945678901'), (1, 'RUC', '20567890126', 'ElectroHome', 'Av. Tecnologia 987, Cusco', 'Cusco', 'Cusco', 'Peru', 'Luisa Fernandez', 'luisa@electrohome.com', '956789012'), (1, 'DNI', '34561230', 'Laura Torres', 'Calle Estrella 111, Iquitos', 'Iquitos', 'Loreto', 'Peru', 'Laura Torres', 'laura@example.com', '967890123'), (1, 'RUC', '20567890127', 'ConstruMax', 'Av. Constructores 222, Huancayo', 'Huancayo', 'Junin', 'Peru', 'Roberto Diaz', 'roberto@construmax.com', '978901234'), (1, 'DNI', '45618901', 'Sofia Ramirez', 'Calle Arcoiris 333, Tacna', 'Tacna', 'Tacna', 'Peru', 'Sofia Ramirez', 'sofia@example.com', '989012345'), (1, 'RUC', '20567890128', 'BathWorld', 'Av. San Martin 444, Puno', 'Puno', 'Puno', 'Peru', 'Jorge Morales', 'jorge@bathworld.com', '990123456'), (1, 'DNI', '56189012', 'Carlos Mendoza', 'Calle Rio 555, Lima', 'San Isidro', 'Lima', 'Peru', 'Carlos Mendoza', 'carlos@example.com', '991234567'), (1, 'RUC', '20567890129', 'TechStore', 'Av. Innovacion 666, Arequipa', 'Cayma', 'Arequipa', 'Peru', 'Ana Silva', 'ana@techstore.com', '992345678'), (1, 'DNI', '67890813', 'Luis Torres', 'Calle Mar 777, Trujillo', 'Trujillo', 'La Libertad', 'Peru', 'Luis Torres', 'luis@example.com', '993456789'), (1, 'RUC', '20567890130', 'HomeCenter', 'Av. Hogar 888, Chiclayo', 'Chiclayo', 'Lambayeque', 'Peru', 'Maria Fernandez', 'maria@homecenter.com', '994567890'), (1, 'DNI', '78901664', 'Jorge Ramirez', 'Calle Sol 999, Piura', 'Piura', 'Piura', 'Peru', 'Jorge Ramirez', 'jorge@example.com', '995678901'), (1, 'RUC', '20567890131', 'ElectroMax', 'Av. Electricidad 101, Cusco', 'Cusco', 'Cusco', 'Peru', 'Sofia Gomez', 'sofia@electromax.com', '996789012'), (1, 'DNI', '89872345', 'Pedro Castro', 'Calle Luna 202, Iquitos', 'Iquitos', 'Loreto', 'Peru', 'Pedro Castro', 'pedro@example.com', '997890123'), (1, 'RUC', '20567890132', 'ConstruHome', 'Av. Construccion 303, Huancayo', 'Huancayo', 'Junin', 'Peru', 'Luis Ramirez', 'luis@construhome.com', '998901234'), (1, 'DNI', '90128756', 'Ana Silva', 'Calle Arcoiris 404, Tacna', 'Tacna', 'Tacna', 'Peru', 'Ana Silva', 'ana@example.com', '999012345'), (1, 'RUC', '20567890133', 'BathPlus', 'Av. San Martin 505, Puno', 'Puno', 'Puno', 'Peru', 'Jorge Morales', 'jorge@bathplus.com', '990123456'), (1, 'DNI', '01230987', 'Carlos Gomez', 'Calle Rio 606, Lima', 'San Isidro', 'Lima', 'Peru', 'Carlos Gomez', 'carlos@example.com', '991234567'), (1, 'RUC', '20567890134', 'TechPlus', 'Av. Innovacion 707, Arequipa', 'Cayma', 'Arequipa', 'Peru', 'Ana Silva', 'ana@techplus.com', '992345678'), (1, 'DNI', '12344432', 'Luis Fernandez', 'Calle Mar 808, Trujillo', 'Trujillo', 'La Libertad', 'Peru', 'Luis Fernandez', 'luis@example.com', '993456789'), (1, 'RUC', '20567890135', 'HomePlus', 'Av. Hogar 909, Chiclayo', 'Chiclayo', 'Lambayeque', 'Peru', 'Maria Fernandez', 'maria@homeplus.com', '994567890'), (1, 'DNI', '23458642', 'Jorge Castro', 'Calle Sol 101, Piura', 'Piura', 'Piura', 'Peru', 'Jorge Castro', 'jorge@example.com', '995678901'), (1, 'RUC', '20567890136', 'ElectroPlus', 'Av. Electricidad 202, Cusco', 'Cusco', 'Cusco', 'Peru', 'Sofia Gomez', 'sofia@electroplus.com', '996789012'), (1, 'DNI', '34002340', 'Pedro Ramirez', 'Calle Luna 303, Iquitos', 'Iquitos', 'Loreto', 'Peru', 'Pedro Ramirez', 'pedro@example.com', '997890123'), (1, 'RUC', '20567890137', 'ConstruPlus', 'Av. Construccion 404, Huancayo', 'Huancayo', 'Junin', 'Peru', 'Luis Ramirez', 'luis@construplus.com', '998901234'), (1, 'DNI', '45678901', 'Ana Gomez', 'Calle Arcoiris 505, Tacna', 'Tacna', 'Tacna', 'Peru', 'Ana Gomez', 'ana@example.com', '999012345'), (1, 'RUC', '20567890138', 'BathMax', 'Av. San Martin 606, Puno', 'Puno', 'Puno', 'Peru', 'Jorge Morales', 'jorge@bathmax.com', '990123456'), (1, 'DNI', '56789012', 'Carlos Fernandez', 'Calle Rio 707, Lima', 'San Isidro', 'Lima', 'Peru', 'Carlos Fernandez', 'carlos@example.com', '991234567'), (1, 'RUC', '20567890139', 'TechMax', 'Av. Innovacion 808, Arequipa', 'Cayma', 'Arequipa', 'Peru', 'Ana Silva', 'ana@techmax.com', '992345678'), (1, 'DNI', '67890123', 'Luis Gomez', 'Calle Mar 909, Trujillo', 'Trujillo', 'La Libertad', 'Peru', 'Luis Gomez', 'luis@example.com', '993456789'), (1, 'RUC', '20567890140', 'HomeMax', 'Av. Hogar 101, Chiclayo', 'Chiclayo', 'Lambayeque', 'Peru', 'Maria Fernandez', 'maria@homemax.com', '994567890'), (1, 'DNI', '78901234', 'Jorge Fernandez', 'Calle Sol 202, Piura', 'Piura', 'Piura', 'Peru', 'Jorge Fernandez', 'jorge@example.com', '995678901'), (1, 'RUC', '20567890141', 'ElectroMax', 'Av. Electricidad 303, Cusco', 'Cusco', 'Cusco', 'Peru', 'Sofia Gomez', 'sofia@electromax.com', '996789012'), (1, 'DNI', '89012345', 'Pedro Gomez', 'Calle Luna 404, Iquitos', 'Iquitos', 'Loreto', 'Peru', 'Pedro Gomez', 'pedro@example.com', '997890123'), (1, 'RUC', '20567890142', 'ConstruMax', 'Av. Construccion 505, Huancayo', 'Huancayo', 'Junin', 'Peru', 'Luis Ramirez', 'luis@construmax.com', '998901234'), (1, 'DNI', '90123456', 'Ana Fernandez', 'Calle Arcoiris 606, Tacna', 'Tacna', 'Tacna', 'Peru', 'Ana Fernandez', 'ana@example.com', '999012345'), (1, 'RUC', '20567890143', 'BathPlus', 'Av. San Martin 707, Puno', 'Puno', 'Puno', 'Peru', 'Jorge Morales', 'jorge@bathplus.com', '990123456'), (1, 'DNI', '01234567', 'Carlos Ramirez', 'Calle Rio 808, Lima', 'San Isidro', 'Lima', 'Peru', 'Carlos Ramirez', 'carlos@example.com', '991234567'), (1, 'RUC', '20567890144', 'TechHome', 'Av. Innovacion 909, Arequipa', 'Cayma', 'Arequipa', 'Peru', 'Ana Silva', 'ana@techhome.com', '992345678'), (1, 'DNI', '12345678', 'Luis Castro', 'Calle Mar 101, Trujillo', 'Trujillo', 'La Libertad', 'Peru', 'Luis Castro', 'luis@example.com', '993456789'), (1, 'RUC', '20567890145', 'HomeTech', 'Av. Hogar 202, Chiclayo', 'Chiclayo', 'Lambayeque', 'Peru', 'Maria Fernandez', 'maria@hometech.com', '994567890'), (1, 'DNI', '23456789', 'Jorge Gomez', 'Calle Sol 303, Piura', 'Piura', 'Piura', 'Peru', 'Jorge Gomez', 'jorge@example.com', '995678901'), (1, 'RUC', '20567890146', 'ElectroTech', 'Av. Electricidad 404, Cusco', 'Cusco', 'Cusco', 'Peru', 'Sofia Gomez', 'sofia@electrotech.com', '996789012'), (1, 'DNI', '34567890', 'Pedro Fernandez', 'Calle Luna 505, Iquitos', 'Iquitos', 'Loreto', 'Peru', 'Pedro Fernandez', 'pedro@example.com', '997890123'), (1, 'RUC', '20567890147', 'ConstruTech', 'Av. Construccion 606, Huancayo', 'Huancayo', 'Junin', 'Peru', 'Luis Ramirez', 'luis@construtech.com', '998901234'), (1, 'DNI', '45118901', 'Ana Ramirez', 'Calle Arcoiris 707, Tacna', 'Tacna', 'Tacna', 'Peru', 'Ana Ramirez', 'ana@example.com', '999012345'), (1, 'RUC', '20567890148', 'BathTech', 'Av. San Martin 808, Puno', 'Puno', 'Puno', 'Peru', 'Jorge Morales', 'jorge@bathtech.com', '990123456'), (1, 'DNI', '56781112', 'Carlos Castro', 'Calle Rio 909, Lima', 'San Isidro', 'Lima', 'Peru', 'Carlos Castro', 'carlos@example.com', '991234567'), (1, 'RUC', '20567890149', 'TechWorld', 'Av. Innovacion 101, Arequipa', 'Cayma', 'Arequipa', 'Peru', 'Ana Silva', 'ana@techworld.com', '992345678'), (1, 'DNI', '67822123', 'Luis Ramirez', 'Calle Mar 202, Trujillo', 'Trujillo', 'La Libertad', 'Peru', 'Luis Ramirez', 'luis@example.com', '993456789'), (1, 'RUC', '20567890150', 'HomeWorld', 'Av. Hogar 303, Chiclayo', 'Chiclayo', 'Lambayeque', 'Peru', 'Maria Fernandez', 'maria@homeworld.com', '994567890'), (1, 'DNI', '78905234', 'Jorge Castro', 'Calle Sol 404, Piura', 'Piura', 'Piura', 'Peru', 'Jorge Castro', 'jorge@example.com', '995678901'), (1, 'RUC', '20567890151', 'ElectroWorld', 'Av. Electricidad 505, Cusco', 'Cusco', 'Cusco', 'Peru', 'Sofia Gomez', 'sofia@electroworld.com', '996789012'), (1, 'DNI', '89075345', 'Pedro Ramirez', 'Calle Luna 606, Iquitos', 'Iquitos', 'Loreto', 'Peru', 'Pedro Ramirez', 'pedro@example.com', '997890123'), (1, 'RUC', '20567890152', 'ConstruWorld', 'Av. Construccion 707, Huancayo', 'Huancayo', 'Junin', 'Peru', 'Luis Ramirez', 'luis@construworld.com', '998901234'), (1, 'DNI', '90123451', 'Ana Castro', 'Calle Arcoiris 808, Tacna', 'Tacna', 'Tacna', 'Peru', 'Ana Castro', 'ana@example.com', '999012345'), (1, 'RUC', '20567890153', 'BathWorld', 'Av. San Martin 909, Puno', 'Puno', 'Puno', 'Peru', 'Jorge Morales', 'jorge@bathworld.com', '990123456'), (1, 'DNI', '01975167', 'Carlos Ramirez', 'Calle Rio 101, Lima', 'San Isidro', 'Lima', 'Peru', 'Carlos Ramirez', 'carlos@example.com', '991234567'), (1, 'RUC', '20567890154', 'TechGlobal', 'Av. Innovacion 202, Arequipa', 'Cayma', 'Arequipa', 'Peru', 'Ana Silva', 'ana@techglobal.com', '992345678'), (1, 'DNI', '12321278', 'Luis Castro', 'Calle Mar 303, Trujillo', 'Trujillo', 'La Libertad', 'Peru', 'Luis Castro', 'luis@example.com', '993456789'), (1, 'RUC', '20567890155', 'HomeGlobal', 'Av. Hogar 404, Chiclayo', 'Chiclayo', 'Lambayeque', 'Peru', 'Maria Fernandez', 'maria@homeglobal.com', '994567890'), (1, 'DNI', '23498089', 'Jorge Ramirez', 'Calle Sol 505, Piura', 'Piura', 'Piura', 'Peru', 'Jorge Ramirez', 'jorge@example.com', '995678901'), (1, 'RUC', '20567890156', 'ElectroGlobal', 'Av. Electricidad 606, Cusco', 'Cusco', 'Cusco', 'Peru', 'Sofia Gomez', 'sofia@electroglobal.com', '996789012'), (1, 'DNI', '34111290', 'Pedro Castro', 'Calle Luna 707, Iquitos', 'Iquitos', 'Loreto', 'Peru', 'Pedro Castro', 'pedro@example.com', '997890123'), (1, 'RUC', '20567810157', 'ConstruGlobal', 'Av. Construccion 808, Huancayo', 'Huancayo', 'Junin', 'Peru', 'Luis Ramirez', 'luis@construglobal.com', '998901234'), (1, 'DNI', '45178901', 'Ana Ramirez', 'Calle Arcoiris 909, Tacna', 'Tacna', 'Tacna', 'Peru', 'Ana Ramirez', 'ana@example.com', '999012345'), (1, 'RUC', '20567890158', 'BathGlobal', 'Av. San Martin 101, Puno', 'Puno', 'Puno', 'Peru', 'Jorge Morales', 'jorge@bathglobal.com', '990123456'), (1, 'DNI', '56783012', 'Carlos Castro', 'Calle Rio 202, Lima', 'San Isidro', 'Lima', 'Peru', 'Carlos Castro', 'carlos@example.com', '991234567'), (1, 'RUC', '20567890159', 'TechUniverse', 'Av. Innovacion 303, Arequipa', 'Cayma', 'Arequipa', 'Peru', 'Ana Silva', 'ana@techuniverse.com', '992345678'), (1, 'DNI', '67110123', 'Luis Ramirez', 'Calle Mar 404, Trujillo', 'Trujillo', 'La Libertad', 'Peru', 'Luis Ramirez', 'luis@example.com', '993456789'), (1, 'RUC', '20567890160', 'HomeUniverse', 'Av. Hogar 505, Chiclayo', 'Chiclayo', 'Lambayeque', 'Peru', 'Maria Fernandez', 'maria@homeuniverse.com', '994567890'), (1, 'DNI', '78932534', 'Jorge Castro', 'Calle Sol 606, Piura', 'Piura', 'Piura', 'Peru', 'Jorge Castro', 'jorge@example.com', '995678901'), (1, 'RUC', '20567890161', 'ElectroUniverse', 'Av. Electricidad 707, Cusco', 'Cusco', 'Cusco', 'Peru', 'Sofia Gomez', 'sofia@electrouniverse.com', '996789012'), (1, 'DNI', '89022345', 'Pedro Ramirez', 'Calle Luna 808, Iquitos', 'Iquitos', 'Loreto', 'Peru', 'Pedro Ramirez', 'pedro@example.com', '997890123'), (1, 'RUC', '20567890162', 'ConstruUniverse', 'Av. Construccion 909, Huancayo', 'Huancayo', 'Junin', 'Peru', 'Luis Ramirez', 'luis@construuniverse.com', '998901234');

INSERT INTO Sales (company_id, customer_id, total, payment_status, sale_date) VALUES (1, 1, 500.00, 'complete', '2025-03-24 12:00:00'), (1, 2, 1200.00, 'pending', '2025-03-24 12:00:00'), (1, 3, 300.00, 'complete', '2025-03-24 12:00:00'), (1, 4, 750.00, 'partial', '2025-03-24 12:00:00'), (1, 5, 450.00, 'complete', '2025-03-24 12:00:00'), (1, 6, 900.00, 'pending', '2025-03-24 12:00:00'), (1, 7, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 8, 1500.00, 'partial', '2025-03-24 12:00:00'), (1, 9, 350.00, 'complete', '2025-03-24 12:00:00'), (1, 10, 800.00, 'pending', '2025-03-24 12:00:00'), (1, 11, 400.00, 'complete', '2025-03-24 12:00:00'), (1, 12, 950.00, 'pending', '2025-03-24 12:00:00'), (1, 13, 550.00, 'complete', '2025-03-24 12:00:00'), (1, 14, 700.00, 'partial', '2025-03-24 12:00:00'), (1, 15, 850.00, 'complete', '2025-03-24 12:00:00'), (1, 16, 300.00, 'pending', '2025-03-24 12:00:00'), (1, 17, 1200.00, 'complete', '2025-03-24 12:00:00'), (1, 18, 450.00, 'partial', '2025-03-24 12:00:00'), (1, 19, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 20, 900.00, 'pending', '2025-03-24 12:00:00'), (1, 21, 350.00, 'complete', '2025-03-24 12:00:00'), (1, 22, 800.00, 'pending', '2025-03-24 12:00:00'), (1, 23, 500.00, 'complete', '2025-03-24 12:00:00'), (1, 24, 1200.00, 'partial', '2025-03-24 12:00:00'), (1, 25, 300.00, 'complete', '2025-03-24 12:00:00'), (1, 26, 750.00, 'pending', '2025-03-24 12:00:00'), (1, 27, 450.00, 'complete', '2025-03-24 12:00:00'), (1, 28, 900.00, 'partial', '2025-03-24 12:00:00'), (1, 29, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 30, 1500.00, 'pending', '2025-03-24 12:00:00'), (1, 31, 400.00, 'complete', '2025-03-24 12:00:00'), (1, 32, 950.00, 'pending', '2025-03-24 12:00:00'), (1, 33, 550.00, 'complete', '2025-03-24 12:00:00'), (1, 34, 700.00, 'partial', '2025-03-24 12:00:00'), (1, 35, 850.00, 'complete', '2025-03-24 12:00:00'), (1, 36, 300.00, 'pending', '2025-03-24 12:00:00'), (1, 37, 1200.00, 'complete', '2025-03-24 12:00:00'), (1, 38, 450.00, 'partial', '2025-03-24 12:00:00'), (1, 39, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 40, 900.00, 'pending', '2025-03-24 12:00:00'), (1, 41, 350.00, 'complete', '2025-03-24 12:00:00'), (1, 42, 800.00, 'pending', '2025-03-24 12:00:00'), (1, 43, 500.00, 'complete', '2025-03-24 12:00:00'), (1, 44, 1200.00, 'partial', '2025-03-24 12:00:00'), (1, 45, 300.00, 'complete', '2025-03-24 12:00:00'), (1, 46, 750.00, 'pending', '2025-03-24 12:00:00'), (1, 47, 450.00, 'complete', '2025-03-24 12:00:00'), (1, 48, 900.00, 'partial', '2025-03-24 12:00:00'), (1, 49, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 50, 1500.00, 'pending', '2025-03-24 12:00:00'), (1, 51, 400.00, 'complete', '2025-03-24 12:00:00'), (1, 52, 950.00, 'pending', '2025-03-24 12:00:00'), (1, 53, 550.00, 'complete', '2025-03-24 12:00:00'), (1, 54, 700.00, 'partial', '2025-03-24 12:00:00'), (1, 55, 850.00, 'complete', '2025-03-24 12:00:00'), (1, 56, 300.00, 'pending', '2025-03-24 12:00:00'), (1, 57, 1200.00, 'complete', '2025-03-24 12:00:00'), (1, 58, 450.00, 'partial', '2025-03-24 12:00:00'), (1, 59, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 60, 900.00, 'pending', '2025-03-24 12:00:00'), (1, 61, 350.00, 'complete', '2025-03-24 12:00:00'), (1, 62, 800.00, 'pending', '2025-03-24 12:00:00'), (1, 63, 500.00, 'complete', '2025-03-24 12:00:00'), (1, 64, 1200.00, 'partial', '2025-03-24 12:00:00'), (1, 65, 300.00, 'complete', '2025-03-24 12:00:00'), (1, 66, 750.00, 'pending', '2025-03-24 12:00:00'), (1, 67, 450.00, 'complete', '2025-03-24 12:00:00'), (1, 68, 900.00, 'partial', '2025-03-24 12:00:00'), (1, 69, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 70, 1500.00, 'pending', '2025-03-24 12:00:00'), (1, 71, 400.00, 'complete', '2025-03-24 12:00:00'), (1, 72, 950.00, 'pending', '2025-03-24 12:00:00'), (1, 73, 550.00, 'complete', '2025-03-24 12:00:00'), (1, 74, 700.00, 'partial', '2025-03-24 12:00:00'), (1, 75, 850.00, 'complete', '2025-03-24 12:00:00'), (1, 76, 300.00, 'pending', '2025-03-24 12:00:00'), (1, 77, 1200.00, 'complete', '2025-03-24 12:00:00'), (1, 78, 450.00, 'partial', '2025-03-24 12:00:00'), (1, 1, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 2, 900.00, 'pending', '2025-03-24 12:00:00'), (1, 3, 350.00, 'complete', '2025-03-24 12:00:00'), (1, 4, 800.00, 'pending', '2025-03-24 12:00:00'), (1, 5, 500.00, 'complete', '2025-03-24 12:00:00'), (1, 6, 1200.00, 'partial', '2025-03-24 12:00:00'), (1, 7, 300.00, 'complete', '2025-03-24 12:00:00'), (1, 8, 750.00, 'pending', '2025-03-24 12:00:00'), (1, 9, 450.00, 'complete', '2025-03-24 12:00:00'), (1, 10, 900.00, 'partial', '2025-03-24 12:00:00'), (1, 11, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 12, 1500.00, 'pending', '2025-03-24 12:00:00'), (1, 13, 400.00, 'complete', '2025-03-24 12:00:00'), (1, 14, 950.00, 'pending', '2025-03-24 12:00:00'), (1, 15, 550.00, 'complete', '2025-03-24 12:00:00'), (1, 16, 700.00, 'partial', '2025-03-24 12:00:00'), (1, 17, 850.00, 'complete', '2025-03-24 12:00:00'), (1, 18, 300.00, 'pending', '2025-03-24 12:00:00'), (1, 19, 1200.00, 'complete', '2025-03-24 12:00:00'), (1, 20, 450.00, 'partial', '2025-03-24 12:00:00'), (1, 21, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 22, 900.00, 'pending', '2025-03-24 12:00:00'), (1, 23, 350.00, 'complete', '2025-03-24 12:00:00'), (1, 24, 800.00, 'pending', '2025-03-24 12:00:00'), (1, 25, 500.00, 'complete', '2025-03-24 12:00:00'), (1, 26, 1200.00, 'partial', '2025-03-24 12:00:00'), (1, 27, 300.00, 'complete', '2025-03-24 12:00:00'), (1, 28, 750.00, 'pending', '2025-03-24 12:00:00'), (1, 29, 450.00, 'complete', '2025-03-24 12:00:00'), (1, 30, 900.00, 'partial', '2025-03-24 12:00:00'), (1, 31, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 32, 1500.00, 'pending', '2025-03-24 12:00:00'), (1, 33, 400.00, 'complete', '2025-03-24 12:00:00'), (1, 34, 950.00, 'pending', '2025-03-24 12:00:00'), (1, 35, 550.00, 'complete', '2025-03-24 12:00:00'), (1, 36, 700.00, 'partial', '2025-03-24 12:00:00'), (1, 37, 850.00, 'complete', '2025-03-24 12:00:00'), (1, 38, 300.00, 'pending', '2025-03-24 12:00:00'), (1, 39, 1200.00, 'complete', '2025-03-24 12:00:00'), (1, 40, 450.00, 'partial', '2025-03-24 12:00:00'), (1, 41, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 42, 900.00, 'pending', '2025-03-24 12:00:00'), (1, 43, 350.00, 'complete', '2025-03-24 12:00:00'), (1, 44, 800.00, 'pending', '2025-03-24 12:00:00'), (1, 45, 500.00, 'complete', '2025-03-24 12:00:00'), (1, 46, 1200.00, 'partial', '2025-03-24 12:00:00'), (1, 47, 300.00, 'complete', '2025-03-24 12:00:00'), (1, 48, 750.00, 'pending', '2025-03-24 12:00:00'), (1, 49, 450.00, 'complete', '2025-03-24 12:00:00'), (1, 50, 900.00, 'partial', '2025-03-24 12:00:00'), (1, 51, 600.00, 'complete', '2025-03-24 12:00:00'), (1, 52, 1500.00, 'pending', '2025-03-24 12:00:00'), (1, 53, 400.00, 'complete', '2025-03-24 12:00:00'), (1, 54, 950.00, 'pending', '2025-03-24 12:00:00'), (1, 55, 550.00, 'complete', '2025-03-24 12:00:00'), (1, 56, 700.00, 'partial', '2025-03-24 12:00:00'), (1, 57, 850.00, 'complete', '2025-03-24 12:00:00'), (1, 58, 300.00, 'pending', '2025-03-24 12:00:00'), (1, 59, 1200.00, 'complete', '2025-03-24 12:00:00'), (1, 60, 450.00, 'partial', '2025-03-24 12:00:00');

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (1, 1, 2, 150.00, 300.00), (1, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (2, 4, 1, 1200.00, 1200.00), (2, 5, 2, 150.00, 300.00), (2, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (3, 2, 1, 250.00, 250.00), (3, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (4, 8, 1, 120.00, 120.00), (4, 9, 2, 50.00, 100.00), (4, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (5, 11, 1, 300.00, 300.00), (5, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (6, 13, 1, 400.00, 400.00), (6, 14, 1, 200.00, 200.00), (6, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (7, 16, 1, 130.00, 130.00), (7, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (8, 18, 1, 60.00, 60.00), (8, 19, 1, 100.00, 100.00), (8, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (9, 21, 1, 350.00, 350.00), (9, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (10, 23, 1, 90.00, 90.00), (10, 24, 1, 140.00, 140.00), (10, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (11, 1, 1, 150.00, 150.00), (11, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (12, 4, 1, 1200.00, 1200.00), (12, 5, 1, 150.00, 150.00), (12, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (13, 2, 1, 250.00, 250.00), (13, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (14, 8, 1, 120.00, 120.00), (14, 9, 1, 50.00, 50.00), (14, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (15, 11, 1, 300.00, 300.00), (15, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (16, 13, 1, 400.00, 400.00), (16, 14, 1, 200.00, 200.00), (16, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (17, 16, 1, 130.00, 130.00), (17, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (18, 18, 1, 60.00, 60.00), (18, 19, 1, 100.00, 100.00), (18, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (19, 21, 1, 350.00, 350.00), (19, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (20, 23, 1, 90.00, 90.00), (20, 24, 1, 140.00, 140.00), (20, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (21, 1, 2, 150.00, 300.00), (21, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (22, 4, 1, 1200.00, 1200.00), (22, 5, 2, 150.00, 300.00), (22, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (23, 2, 1, 250.00, 250.00), (23, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (24, 8, 1, 120.00, 120.00), (24, 9, 2, 50.00, 100.00), (24, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (25, 11, 1, 300.00, 300.00), (25, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (26, 13, 1, 400.00, 400.00), (26, 14, 1, 200.00, 200.00), (26, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (27, 16, 1, 130.00, 130.00), (27, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (28, 18, 1, 60.00, 60.00), (28, 19, 1, 100.00, 100.00), (28, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (29, 21, 1, 350.00, 350.00), (29, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (30, 23, 1, 90.00, 90.00), (30, 24, 1, 140.00, 140.00), (30, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (31, 1, 1, 150.00, 150.00), (31, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (32, 4, 1, 1200.00, 1200.00), (32, 5, 1, 150.00, 150.00), (32, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (33, 2, 1, 250.00, 250.00), (33, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (34, 8, 1, 120.00, 120.00), (34, 9, 1, 50.00, 50.00), (34, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (35, 11, 1, 300.00, 300.00), (35, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (36, 13, 1, 400.00, 400.00), (36, 14, 1, 200.00, 200.00), (36, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (37, 16, 1, 130.00, 130.00), (37, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (38, 18, 1, 60.00, 60.00), (38, 19, 1, 100.00, 100.00), (38, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (39, 21, 1, 350.00, 350.00), (39, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (40, 23, 1, 90.00, 90.00), (40, 24, 1, 140.00, 140.00), (40, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (41, 1, 2, 150.00, 300.00), (41, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (42, 4, 1, 1200.00, 1200.00), (42, 5, 2, 150.00, 300.00), (42, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (43, 2, 1, 250.00, 250.00), (43, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (44, 8, 1, 120.00, 120.00), (44, 9, 2, 50.00, 100.00), (44, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (45, 11, 1, 300.00, 300.00), (45, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (46, 13, 1, 400.00, 400.00), (46, 14, 1, 200.00, 200.00), (46, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (47, 16, 1, 130.00, 130.00), (47, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (48, 18, 1, 60.00, 60.00), (48, 19, 1, 100.00, 100.00), (48, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (49, 21, 1, 350.00, 350.00), (49, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (50, 23, 1, 90.00, 90.00), (50, 24, 1, 140.00, 140.00), (50, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (51, 1, 1, 150.00, 150.00), (51, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (52, 4, 1, 1200.00, 1200.00), (52, 5, 1, 150.00, 150.00), (52, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (53, 2, 1, 250.00, 250.00), (53, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (54, 8, 1, 120.00, 120.00), (54, 9, 1, 50.00, 50.00), (54, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (55, 11, 1, 300.00, 300.00), (55, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (56, 13, 1, 400.00, 400.00), (56, 14, 1, 200.00, 200.00), (56, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (57, 16, 1, 130.00, 130.00), (57, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (58, 18, 1, 60.00, 60.00), (58, 19, 1, 100.00, 100.00), (58, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (59, 21, 1, 350.00, 350.00), (59, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (60, 23, 1, 90.00, 90.00), (60, 24, 1, 140.00, 140.00), (60, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (61, 1, 2, 150.00, 300.00), (61, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (62, 4, 1, 1200.00, 1200.00), (62, 5, 2, 150.00, 300.00), (62, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (63, 2, 1, 250.00, 250.00), (63, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (64, 8, 1, 120.00, 120.00), (64, 9, 2, 50.00, 100.00), (64, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (65, 11, 1, 300.00, 300.00), (65, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (66, 13, 1, 400.00, 400.00), (66, 14, 1, 200.00, 200.00), (66, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (67, 16, 1, 130.00, 130.00), (67, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (68, 18, 1, 60.00, 60.00), (68, 19, 1, 100.00, 100.00), (68, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (69, 21, 1, 350.00, 350.00), (69, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (70, 23, 1, 90.00, 90.00), (70, 24, 1, 140.00, 140.00), (70, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (71, 1, 1, 150.00, 150.00), (71, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (72, 4, 1, 1200.00, 1200.00), (72, 5, 1, 150.00, 150.00), (72, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (73, 2, 1, 250.00, 250.00), (73, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (74, 8, 1, 120.00, 120.00), (74, 9, 1, 50.00, 50.00), (74, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (75, 11, 1, 300.00, 300.00), (75, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (76, 13, 1, 400.00, 400.00), (76, 14, 1, 200.00, 200.00), (76, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (77, 16, 1, 130.00, 130.00), (77, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (78, 18, 1, 60.00, 60.00), (78, 19, 1, 100.00, 100.00), (78, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (79, 21, 1, 350.00, 350.00), (79, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (80, 23, 1, 90.00, 90.00), (80, 24, 1, 140.00, 140.00), (80, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (81, 1, 2, 150.00, 300.00), (81, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (82, 4, 1, 1200.00, 1200.00), (82, 5, 2, 150.00, 300.00), (82, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (83, 2, 1, 250.00, 250.00), (83, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (84, 8, 1, 120.00, 120.00), (84, 9, 2, 50.00, 100.00), (84, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (85, 11, 1, 300.00, 300.00), (85, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (86, 13, 1, 400.00, 400.00), (86, 14, 1, 200.00, 200.00), (86, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (87, 16, 1, 130.00, 130.00), (87, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (88, 18, 1, 60.00, 60.00), (88, 19, 1, 100.00, 100.00), (88, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (89, 21, 1, 350.00, 350.00), (89, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (90, 23, 1, 90.00, 90.00), (90, 24, 1, 140.00, 140.00), (90, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (91, 1, 1, 150.00, 150.00), (91, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (92, 4, 1, 1200.00, 1200.00), (92, 5, 1, 150.00, 150.00), (92, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (93, 2, 1, 250.00, 250.00), (93, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (94, 8, 1, 120.00, 120.00), (94, 9, 1, 50.00, 50.00), (94, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (95, 11, 1, 300.00, 300.00), (95, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (96, 13, 1, 400.00, 400.00), (96, 14, 1, 200.00, 200.00), (96, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (97, 16, 1, 130.00, 130.00), (97, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (98, 18, 1, 60.00, 60.00), (98, 19, 1, 100.00, 100.00), (98, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (99, 21, 1, 350.00, 350.00), (99, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (100, 23, 1, 90.00, 90.00), (100, 24, 1, 140.00, 140.00), (100, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (101, 1, 2, 150.00, 300.00), (101, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (102, 4, 1, 1200.00, 1200.00), (102, 5, 2, 150.00, 300.00), (102, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (103, 2, 1, 250.00, 250.00), (103, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (104, 8, 1, 120.00, 120.00), (104, 9, 2, 50.00, 100.00), (104, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (105, 11, 1, 300.00, 300.00), (105, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (106, 13, 1, 400.00, 400.00), (106, 14, 1, 200.00, 200.00), (106, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (107, 16, 1, 130.00, 130.00), (107, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (108, 18, 1, 60.00, 60.00), (108, 19, 1, 100.00, 100.00), (108, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (109, 21, 1, 350.00, 350.00), (109, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (110, 23, 1, 90.00, 90.00), (110, 24, 1, 140.00, 140.00), (110, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (111, 1, 1, 150.00, 150.00), (111, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (112, 4, 1, 1200.00, 1200.00), (112, 5, 1, 150.00, 150.00), (112, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (113, 2, 1, 250.00, 250.00), (113, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (114, 8, 1, 120.00, 120.00), (114, 9, 1, 50.00, 50.00), (114, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (115, 11, 1, 300.00, 300.00), (115, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (116, 13, 1, 400.00, 400.00), (116, 14, 1, 200.00, 200.00), (116, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (117, 16, 1, 130.00, 130.00), (117, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (118, 18, 1, 60.00, 60.00), (118, 19, 1, 100.00, 100.00), (118, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (119, 21, 1, 350.00, 350.00), (119, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (120, 23, 1, 90.00, 90.00), (120, 24, 1, 140.00, 140.00), (120, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (121, 1, 2, 150.00, 300.00), (121, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (122, 4, 1, 1200.00, 1200.00), (122, 5, 2, 150.00, 300.00), (122, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (123, 2, 1, 250.00, 250.00), (123, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (124, 8, 1, 120.00, 120.00), (124, 9, 2, 50.00, 100.00), (124, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (125, 11, 1, 300.00, 300.00), (125, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (126, 13, 1, 400.00, 400.00), (126, 14, 1, 200.00, 200.00), (126, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (127, 16, 1, 130.00, 130.00), (127, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (128, 18, 1, 60.00, 60.00), (128, 19, 1, 100.00, 100.00), (128, 20, 1, 450.00, 450.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (129, 21, 1, 350.00, 350.00), (129, 22, 1, 180.00, 180.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (130, 23, 1, 90.00, 90.00), (130, 24, 1, 140.00, 140.00), (130, 25, 1, 40.00, 40.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (131, 1, 1, 150.00, 150.00), (131, 3, 1, 300.00, 300.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (132, 4, 1, 1200.00, 1200.00), (132, 5, 1, 150.00, 150.00), (132, 7, 1, 80.00, 80.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (133, 2, 1, 250.00, 250.00), (133, 6, 1, 250.00, 250.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (134, 8, 1, 120.00, 120.00), (134, 9, 1, 50.00, 50.00), (134, 10, 1, 70.00, 70.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (135, 11, 1, 300.00, 300.00), (135, 12, 1, 350.00, 350.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (136, 13, 1, 400.00, 400.00), (136, 14, 1, 200.00, 200.00), (136, 15, 1, 150.00, 150.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (137, 16, 1, 130.00, 130.00), (137, 17, 1, 90.00, 90.00);

INSERT INTO Sales_Details (sale_id, product_id, quantity, unit_price, subtotal) VALUES (138, 18, 1, 60.00, 60.00), (138, 19, 1, 100.00, 100.00), (138, 20, 1, 450.00, 450.00);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (1, 500.00, 'credit card', '2023-10-01 10:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (2, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (3, 300.00, 'transfer', '2023-10-02 11:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (4, 500.00, 'transfer', '2023-10-03 12:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (5, 450.00, 'debit card', '2023-10-04 13:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (6, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (7, 600.00, 'credit card', '2023-10-05 14:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (8, 1000.00, 'transfer', '2023-10-06 15:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (9, 350.00, 'credit card', '2023-10-07 16:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (10, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (11, 400.00, 'debit card', '2023-10-08 17:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (12, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (13, 550.00, 'transfer', '2023-10-09 18:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (14, 500.00, 'debit card', '2023-10-10 19:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (15, 850.00, 'credit card', '2023-10-11 20:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (16, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (17, 1200.00, 'debit card', '2023-10-12 21:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (18, 450.00, 'credit card', '2023-10-13 22:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (19, 600.00, 'transfer', '2023-10-14 23:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (20, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (21, 350.00, 'credit card', '2023-10-15 10:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (22, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (23, 500.00, 'debit card', '2023-10-16 11:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (24, 1200.00, 'credit card', '2023-10-17 12:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (25, 300.00, 'debit card', '2023-10-18 13:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (26, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (27, 450.00, 'transfer', '2023-10-19 14:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (28, 900.00, 'debit card', '2023-10-20 15:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (29, 600.00, 'credit card', '2023-10-21 16:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (30, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (31, 400.00, 'debit card', '2023-10-22 17:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (32, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (33, 550.00, 'credit card', '2023-10-23 18:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (34, 700.00, 'transfer', '2023-10-24 19:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (35, 850.00, 'credit card', '2023-10-25 20:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (36, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (37, 1200.00, 'debit card', '2023-10-26 21:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (38, 450.00, 'credit card', '2023-10-27 22:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (39, 600.00, 'debit card', '2023-10-28 23:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (40, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (41, 350.00, 'credit card', '2023-10-29 10:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (42, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (43, 500.00, 'transfer', '2023-10-30 11:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (44, 1200.00, 'credit card', '2023-10-31 12:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (45, 300.00, 'debit card', '2023-11-01 13:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (46, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (47, 450.00, 'credit card', '2023-11-02 14:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (48, 900.00, 'debit card', '2023-11-03 15:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (49, 600.00, 'credit card', '2023-11-04 16:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (50, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (51, 400.00, 'debit card', '2023-11-05 17:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (52, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (53, 550.00, 'credit card', '2023-11-06 18:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (54, 700.00, 'debit card', '2023-11-07 19:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (55, 850.00, 'credit card', '2023-11-08 20:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (56, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (57, 1200.00, 'trasnfer', '2023-11-09 21:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (58, 450.00, 'credit card', '2023-11-10 22:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (59, 600.00, 'debit card', '2023-11-11 23:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (60, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (61, 350.00, 'credit card', '2023-11-12 10:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (62, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (63, 500.00, 'debit card', '2023-11-13 11:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (64, 1200.00, 'credit card', '2023-11-14 12:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (65, 300.00, 'debit card', '2023-11-15 13:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (66, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (67, 450.00, 'credit card', '2023-11-16 14:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (68, 900.00, 'debit card', '2023-11-17 15:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (69, 600.00, 'credit card', '2023-11-18 16:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (70, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (71, 400.00, 'transfer', '2023-11-19 17:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (72, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (73, 550.00, 'credit card', '2023-11-20 18:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (74, 700.00, 'debit card', '2023-11-21 19:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (75, 850.00, 'credit card', '2023-11-22 20:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (76, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (77, 1200.00, 'debit card', '2023-11-23 21:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (78, 450.00, 'credit card', '2023-11-24 22:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (79, 600.00, 'debit card', '2023-11-25 23:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (80, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (81, 350.00, 'transfer', '2023-11-26 10:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (82, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (83, 500.00, 'transfer', '2023-11-27 11:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (84, 1200.00, 'credit card', '2023-11-28 12:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (85, 300.00, 'debit card', '2023-11-29 13:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (86, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (87, 450.00, 'credit card', '2023-11-30 14:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (88, 900.00, 'debit card', '2023-12-01 15:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (89, 600.00, 'credit card', '2023-12-02 16:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (90, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (91, 400.00, 'debit card', '2023-12-03 17:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (92, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (93, 550.00, 'credit card', '2023-12-04 18:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (94, 700.00, 'debit card', '2023-12-05 19:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (95, 850.00, 'credit card', '2023-12-06 20:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (96, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (97, 1200.00, 'debit card', '2023-12-07 21:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (98, 450.00, 'credit card', '2023-12-08 22:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (99, 600.00, 'transfer', '2023-12-09 23:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (100, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (101, 350.00, 'credit card', '2023-12-10 10:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (102, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (103, 500.00, 'debit card', '2023-12-11 11:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (104, 1200.00, 'credit card', '2023-12-12 12:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (105, 300.00, 'debit card', '2023-12-13 13:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (106, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (107, 450.00, 'transfer', '2023-12-14 14:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (108, 900.00, 'transfer', '2023-12-15 15:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (109, 600.00, 'credit card', '2023-12-16 16:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (110, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (111, 400.00, 'debit card', '2023-12-17 17:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (112, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (113, 550.00, 'credit card', '2023-12-18 18:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (114, 700.00, 'transfer', '2023-12-19 19:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (115, 850.00, 'credit card', '2023-12-20 20:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (116, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (117, 1200.00, 'debit card', '2023-12-21 21:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (118, 450.00, 'credit card', '2023-12-22 22:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (119, 600.00, 'debit card', '2023-12-23 23:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (120, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (121, 350.00, 'credit card', '2023-12-24 10:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (122, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (123, 500.00, 'debit card', '2023-12-25 11:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (124, 1200.00, 'credit card', '2023-12-26 12:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (125, 300.00, 'debit card', '2023-12-27 13:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (126, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (127, 450.00, 'transfer', '2023-12-28 14:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (128, 900.00, 'debit card', '2023-12-29 15:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (129, 600.00, 'credit card', '2023-12-30 16:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (130, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (131, 400.00, 'debit card', '2023-12-31 17:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (132, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (133, 550.00, 'credit card', '2024-01-01 18:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (134, 700.00, 'debit card', '2024-01-02 19:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (135, 850.00, 'credit card', '2024-01-03 20:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (136, 0.00, NULL, NULL);

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (137, 1200.00, 'transfer', '2024-01-04 21:00:00');

INSERT INTO Payments (sale_id, amount_paid, payment_method, payment_date) VALUES (138, 450.00, 'credit card', '2024-01-05 22:00:00');

INSERT INTO Employees (company_id, name, position, salary, hire_date) VALUES (1, 'Ana Gomez', 'Sales Manager', 3000.00, '2020-01-15'), (1, 'Luis Ramirez', 'Support Technician', 1500.00, '2021-05-10'), (1, 'Carlos Mendoza', 'Sales Representative', 2000.00, '2022-03-15'), (1, 'Ana Silva', 'Marketing Manager', 3500.00, '2021-07-10'), (1, 'Luis Torres', 'IT Support', 1800.00, '2023-01-20'), (1, 'Maria Fernandez', 'Accountant', 2500.00, '2020-11-05'), (1, 'Jorge Ramirez', 'Warehouse Manager', 2200.00, '2022-09-12'), (1, 'Sofia Gomez', 'Customer Support', 1500.00, '2023-05-01'), (1, 'Pedro Castro', 'Logistics Coordinator', 2300.00, '2021-12-18');
