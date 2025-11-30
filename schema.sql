-- BarberPro Schema (DDL) - normalized (PostgreSQL style)
-- Run this first to create the tables

CREATE TABLE clients (
  client_id SERIAL PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  phone VARCHAR(20),
  email VARCHAR(150),
  date_of_birth DATE,
  notes TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE barbers (
  barber_id SERIAL PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  phone VARCHAR(20),
  specialty VARCHAR(100),
  notes TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE services (
  service_id SERIAL PRIMARY KEY,
  service_name VARCHAR(150) NOT NULL,
  duration_min INT NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE barber_services (
  barber_id INT NOT NULL,
  service_id INT NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (barber_id, service_id),
  FOREIGN KEY (barber_id) REFERENCES barbers(barber_id),
  FOREIGN KEY (service_id) REFERENCES services(service_id)
);

CREATE TABLE availabilities (
  id SERIAL PRIMARY KEY,
  barber_id INT NOT NULL,
  day_of_week SMALLINT NOT NULL, -- 0=Sunday .. 6=Saturday
  start_time TIME NOT NULL,
  end_time TIME NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  FOREIGN KEY (barber_id) REFERENCES barbers(barber_id)
);

-- Enum-like table for appointment status (safer than raw text for FK)
CREATE TABLE appointment_status (
  status TEXT PRIMARY KEY
);

INSERT INTO appointment_status(status) VALUES
('agendado'), ('confirmado'), ('concluido'), ('cancelado'), ('remarcado');

CREATE TABLE appointments (
  appointment_id SERIAL PRIMARY KEY,
  client_id INT NOT NULL,
  barber_id INT NOT NULL,
  service_id INT NOT NULL,
  appointment_date DATE NOT NULL,
  start_time TIME NOT NULL,
  actual_duration_min INT,
  status TEXT NOT NULL DEFAULT 'agendado',
  charged_price DECIMAL(10,2),
  notes TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  FOREIGN KEY (client_id) REFERENCES clients(client_id),
  FOREIGN KEY (barber_id) REFERENCES barbers(barber_id),
  FOREIGN KEY (service_id) REFERENCES services(service_id),
  FOREIGN KEY (status) REFERENCES appointment_status(status)
);
