-- create database
CREATE DATABASE salon;

\c salon

-- customers table
CREATE TABLE customers (
  customer_id SERIAL PRIMARY KEY,
  phone VARCHAR(255) UNIQUE NOT NULL,
  name VARCHAR(255) NOT NULL
);

-- services table
CREATE TABLE services (
  service_id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL
);

-- appointments table
CREATE TABLE appointments (
  appointment_id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL REFERENCES customers(customer_id),
  service_id INT NOT NULL REFERENCES services(service_id),
  time VARCHAR(255) NOT NULL
);

-- at least three services, with one having service_id = 1
INSERT INTO services(service_id, name) VALUES
(1, 'cut'),
(2, 'color'),
(3, 'perm')
ON CONFLICT DO NOTHING;