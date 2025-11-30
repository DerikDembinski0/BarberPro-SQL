-- Inserts de exemplo para povoar o banco BarberPro
-- Cada INSERT em linha separada

-- Clientes
INSERT INTO clients (name, phone, email, date_of_birth, notes) VALUES ('João Silva','(69)99999-0001','joao@example.com','1990-05-10', 'Cliente frequente');
INSERT INTO clients (name, phone, email, date_of_birth, notes) VALUES ('Pedro Henrique','(69)99999-0002','pedro@example.com','1985-02-20', NULL);
INSERT INTO clients (name, phone, email, date_of_birth, notes) VALUES ('Lucas Moraes','(69)99999-0003', NULL, NULL, 'Prefere cortes rápidos');

-- Barbeiros
INSERT INTO barbers (name, phone, specialty) VALUES ('Carlos','(69)99988-1111','Cortes masculinos');
INSERT INTO barbers (name, phone, specialty) VALUES ('Rafael','(69)99988-2222','Barba e acabamento');
INSERT INTO barbers (name, phone, specialty) VALUES ('Mateus','(69)99988-3333','Coloração e design');

-- Serviços
INSERT INTO services (service_name, duration_min, price) VALUES ('Corte Masculino', 30, 35.00);
INSERT INTO services (service_name, duration_min, price) VALUES ('Barba', 20, 20.00);
INSERT INTO services (service_name, duration_min, price) VALUES ('Corte + Barba', 50, 50.00);
INSERT INTO services (service_name, duration_min, price) VALUES ('Sobrancelha', 15, 15.00);

-- Relacionamento barbeiro-serviço
INSERT INTO barber_services (barber_id, service_id) VALUES (1,1);
INSERT INTO barber_services (barber_id, service_id) VALUES (1,2);
INSERT INTO barber_services (barber_id, service_id) VALUES (2,2);
INSERT INTO barber_services (barber_id, service_id) VALUES (2,3);
INSERT INTO barber_services (barber_id, service_id) VALUES (3,1);
INSERT INTO barber_services (barber_id, service_id) VALUES (3,4);

-- Disponibilidades
INSERT INTO availabilities (barber_id, day_of_week, start_time, end_time) VALUES (1,1,'09:00','17:00');
INSERT INTO availabilities (barber_id, day_of_week, start_time, end_time) VALUES (1,3,'09:00','17:00');
INSERT INTO availabilities (barber_id, day_of_week, start_time, end_time) VALUES (2,1,'10:00','18:00');
INSERT INTO availabilities (barber_id, day_of_week, start_time, end_time) VALUES (3,2,'12:00','20:00');

-- Agendamentos
INSERT INTO appointments (client_id, barber_id, service_id, appointment_date, start_time, actual_duration_min, status, charged_price, notes) VALUES (1,1,1,'2025-04-01','14:00',30,'concluido',35.00,'Corte regular');
INSERT INTO appointments (client_id, barber_id, service_id, appointment_date, start_time, actual_duration_min, status, charged_price, notes) VALUES (2,2,2,'2025-04-02','15:30',20,'concluido',20.00,NULL);
INSERT INTO appointments (client_id, barber_id, service_id, appointment_date, start_time, actual_duration_min, status, charged_price, notes) VALUES (1,3,4,'2025-04-03','13:00',15,'concluido',15.00,'Sobrancelha rápida');
INSERT INTO appointments (client_id, barber_id, service_id, appointment_date, start_time, actual_duration_min, status, charged_price, notes) VALUES (3,1,3,'2025-04-04','10:00',NULL,'agendado',50.00,NULL);
