CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role VARCHAR(10) NOT NULL CHECK (role IN ('owner','client')),
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE businesses (
  id SERIAL PRIMARY KEY,
  owner_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name VARCHAR(150) NOT NULL,
  address VARCHAR(255)
);

CREATE TABLE services (
  id SERIAL PRIMARY KEY,
  business_id INT NOT NULL REFERENCES businesses(id) ON DELETE CASCADE,
  name VARCHAR(100) NOT NULL,
  duration_min INT NOT NULL CHECK (duration_min > 0),
  price NUMERIC(10,2) NOT NULL DEFAULT 0
);

CREATE TABLE business_hours (
  id SERIAL PRIMARY KEY,
  business_id INT NOT NULL REFERENCES businesses(id) ON DELETE CASCADE,
  weekday INT NOT NULL CHECK (weekday BETWEEN 0 AND 6),
  open_time TIME NOT NULL,
  close_time TIME NOT NULL,
  UNIQUE (business_id, weekday)
);

CREATE TABLE appointments (
  id SERIAL PRIMARY KEY,
  business_id INT NOT NULL REFERENCES businesses(id) ON DELETE CASCADE,
  service_id INT NOT NULL REFERENCES services(id),
  client_id INT NOT NULL REFERENCES users(id),
  starts_at TIMESTAMP NOT NULL,
  ends_at TIMESTAMP NOT NULL,
  status VARCHAR(15) NOT NULL DEFAULT 'confirmed'
    CHECK (status IN ('confirmed','cancelled')),
  CHECK (ends_at > starts_at)
);