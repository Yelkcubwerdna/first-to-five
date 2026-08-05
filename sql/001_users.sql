-- +goose Up
CREATE TABLE users(
    id UUID PRIMARY KEY gen_random_uuid(),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    skill_rating INT NOT NULL DEFAULT 1500,
    region VARCHAR(10) NOT NULL DEFAULT 'NA-East',
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE games (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    
)