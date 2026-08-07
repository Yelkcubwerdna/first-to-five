-- +goose Up
CREATE TABLE users(
    id UUID PRIMARY KEY gen_random_uuid(),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    region VARCHAR(10) NOT NULL DEFAULT 'NA-East',
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE games (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE user_games (
    user_id UUID NOT NULL REFERENCES users(id),
    game_id UUID NOT NULL REFERENCES games(id),
    skill_rating INT NOT NULL DEFAULT 1500,
    PRIMARY KEY (user_id, game_id)
);

CREATE TYPE match_status_enum AS ENUM ('playing', 'confirmed', 'completed', 'cancelled');

CREATE TABLE matches (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    game_id UUID NOT NULL REFERENCES games(id),
    player1_id UUID NOT NULL REFERENCES users(id),
    player2_id UUID NOT NULL REFERENCES users(id),
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    updated_at TIMESTAMP NOT NULL DEFAULT now(),
    match_status match_status_enum NOT NULL DEFAULT 'playing'
);

CREATE TYPE queue_status_enum AS ENUM ('waiting', 'matched', 'cancelled');

CREATE TABLE queue_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    game_id UUID NOT NULL REFERENCES games(id),
    joined_at TIMESTAMP NOT NULL DEFAULT now(),
    queue_status queue_status_enum NOT NULL DEFAULT 'waiting'
);